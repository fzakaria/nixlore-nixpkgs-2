From: "CodeLongAndProsper90" <CodeLongAndProsper90@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gay: init at 1.2.8
Date: Tue, 18 Jan 2022 23:22:12 +0000
Message-ID: <155541.rc787228795@nixpkgs.nixlore.dev>
In-Reply-To: <155541.rc787222411@nixpkgs.nixlore.dev>
References: <155541@nixpkgs.nixlore.dev> <155541.rc787222411@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155541#discussion_r787228795
X-GitHub-Login: CodeLongAndProsper90
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/gay/default.nix b/pkgs/tools/misc/gay/default.nix
> @@ -0,0 +1,24 @@
> [...]
> +python39Packages.buildPythonPackage rec {
> +  name = "gay";
> +  version = "1.2.8";
> +
> +  src = fetchFromGitHub {
> +    owner = "ms-jpq";
> +    repo = "gay";
> +    rev = "1e3e96815c68214533a925c86a52b0acf832a359";

Last I checked, the repo doesn't have any tags.
