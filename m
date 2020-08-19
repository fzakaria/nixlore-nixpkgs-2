From: "ryantm" <ryantm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fet-sh: init at 1.5
Date: Wed, 19 Aug 2020 21:37:48 +0000
Message-ID: <95766.rc473347411@nixpkgs.nixlore.dev>
In-Reply-To: <95766.patch.6ed22877c02c@nixpkgs.nixlore.dev>
References: <95766@nixpkgs.nixlore.dev> <95766.patch.6ed22877c02c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95766#discussion_r473347411
X-GitHub-Login: ryantm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/fet-sh/default.nix b/pkgs/tools/misc/fet-sh/default.nix
> @@ -0,0 +1,28 @@
> [...]
> +
> +stdenvNoCC.mkDerivation rec {
> +  pname = "fet-sh";
> +  version = "1.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "6gk";
> +    repo = "fet.sh";

```suggestion
    repo = pname;
```
