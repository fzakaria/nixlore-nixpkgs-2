From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] octoprint.python.pkgs.ender3v2tempfix: init at unstable-2021-04-27
Date: Sat, 04 Sep 2021 10:36:22 +0000
Message-ID: <136349.rc702267860@nixpkgs.nixlore.dev>
In-Reply-To: <136349@nixpkgs.nixlore.dev>
References: <136349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136349#discussion_r702267860
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/octoprint/default.nix b/pkgs/applications/misc/octoprint/default.nix
> @@ -107,6 +107,24 @@ let
> [...]
> +        # Built-in dependency
> +        (
> +          self: super: {
> +            file-read-backwards = self.buildPythonPackage rec {
> +              pname = "file-read-backwards";
> +              version = "2.0.0";
> +
> +              src = pkgs.python38Packages.fetchPypi {

Do we really need python38?
