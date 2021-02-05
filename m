From: "sikmir" <sikmir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flavours: init at 0.3.5
Date: Fri, 05 Feb 2021 13:39:29 +0000
Message-ID: <112017.rc570972820@nixpkgs.nixlore.dev>
In-Reply-To: <112017.patch.e7d1e15f45ec@nixpkgs.nixlore.dev>
References: <112017@nixpkgs.nixlore.dev> <112017.patch.e7d1e15f45ec@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112017#discussion_r570972820
X-GitHub-Login: sikmir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/flavours/default.nix b/pkgs/applications/misc/flavours/default.nix
> @@ -0,0 +1,23 @@
> [...]
> +rustPlatform.buildRustPackage rec {
> +  pname = "flavours";
> +  version = "0.3.5";
> +
> +  src = fetchFromGitHub {
> +    owner = "Misterio77";
> +    repo = pname;
> +    rev = "7c834b04f6d7c04252a5ae890034d71693acd343";

```suggestion
    rev = "v${version}";
```
