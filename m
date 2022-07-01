From: "MoritzBoehme" <MoritzBoehme@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] outils: init at 0.10
Date: Fri, 01 Jul 2022 11:45:43 +0000
Message-ID: <179665.rc911889479@nixpkgs.nixlore.dev>
In-Reply-To: <179665.patch.e5af5577c32c@nixpkgs.nixlore.dev>
References: <179665@nixpkgs.nixlore.dev> <179665.patch.e5af5577c32c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/179665#discussion_r911889479
X-GitHub-Login: MoritzBoehme
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/misc/outils/default.nix b/pkgs/tools/misc/outils/default.nix
> @@ -0,0 +1,31 @@
> [...]
> +
> +stdenv.mkDerivation rec {
> +  pname = "outils";
> +  version = "0.10";
> +
> +  src = fetchFromGitHub {
> +    owner = "leahneukirchen";
> +    repo = "${pname}";

```suggestion
    repo = pname;
```
`pname` is already a string. See the [nixpkgs-manual](https://nixos.org/manual/nixpkgs/stable/#sec-syntax)
