From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] linuxPackages.ply: 1.0.beta1-9e810b1 -> 2.1.1
Date: Tue, 17 Aug 2021 04:35:08 +0000
Message-ID: <134266.rc690026606@nixpkgs.nixlore.dev>
In-Reply-To: <134266.patch.637bb5d08591@nixpkgs.nixlore.dev>
References: <134266@nixpkgs.nixlore.dev> <134266.patch.637bb5d08591@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134266#discussion_r690026606
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/os-specific/linux/ply/default.nix b/pkgs/os-specific/linux/ply/default.nix
> @@ -12,8 +12,8 @@ in stdenv.mkDerivation {
>    src = fetchFromGitHub {
>      owner = "iovisor";
>      repo = "ply";
> -    rev = "9e810b157ba079c32c430a7d4c6034826982056e";
> -    sha256 = "15cp6iczawaqlhsa0af6i37zn5iq53kh6ya8s2hzd018yd7mhg50";
> +    rev = "899afb0c35ba2191dd7aa21f13bc7fde2655c475";

I think we can now switch to tags:

```suggestion
    rev = version;
```
