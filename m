From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] microdude: init at 2.3
Date: Thu, 02 Mar 2023 02:42:14 +0000
Message-ID: <219003.rc1122542088@nixpkgs.nixlore.dev>
In-Reply-To: <219003.patch.275fbb48a7b6@nixpkgs.nixlore.dev>
References: <219003@nixpkgs.nixlore.dev> <219003.patch.275fbb48a7b6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219003#discussion_r1122542088
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/microdude/default.nix b/pkgs/applications/audio/microdude/default.nix
> @@ -0,0 +1,59 @@
> [...]
> +, python3Packages
> +}:
> +
> +python3Packages.buildPythonApplication rec {
> +  pname = "microdude";
> +  version = "2.3";
> +
> +  src = fetchgit {

Use fetchFromGitHub.
