From: "vrinek" <vrinek@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] chia: 1.7.0 -> 1.8.1
Date: Tue, 09 May 2023 19:40:41 +0000
Message-ID: <229854.rc1189059795@nixpkgs.nixlore.dev>
In-Reply-To: <229854.patch.486d169958fe@nixpkgs.nixlore.dev>
References: <229854@nixpkgs.nixlore.dev> <229854.patch.486d169958fe@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229854#discussion_r1189059795
X-GitHub-Login: vrinek
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/blockchains/chia/default.nix b/pkgs/applications/blockchains/chia/default.nix
> @@ -34,7 +34,9 @@ let chia = python3Packages.buildPythonApplication rec {
>      aiofiles
>      aiohttp
>      aiosqlite
> +    anyio
>      bitstring
> +    boto3

I am curious, why does Chia need boto3? As far as I know, boto is for provisioning AWS (maybe other clouds too?), and I do not see how this would be a requirement for Chia (which is a blockchain).
