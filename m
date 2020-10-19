From: "fzakaria" <fzakaria@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] documentation: add documentation for buildMaven
Date: Mon, 19 Oct 2020 20:53:26 +0000
Message-ID: <100660.rc508055464@nixpkgs.nixlore.dev>
In-Reply-To: <100660.rc506882692@nixpkgs.nixlore.dev>
References: <100660@nixpkgs.nixlore.dev> <100660.rc506882692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100660#discussion_r508055464
X-GitHub-Login: fzakaria
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/maven.md b/doc/languages-frameworks/maven.md
> @@ -0,0 +1,298 @@
> [...]
> +
> +  src = lib.cleanSourceWith {
> +    filter = lib.cleanSourceFilter;
> +    src = lib.cleanSourceWith {
> +      filter = path: type:
> +        !(lib.pathIsDirectory (path) && baseNameOf (toString (path))
> +          == "target");
> +      src = ./.; # or fetchFromGitHub, cleanSourceWith, etc

Fixed
