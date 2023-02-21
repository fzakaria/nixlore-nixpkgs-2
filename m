From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Cardinal: 22.11 -> 22.12
Date: Tue, 21 Feb 2023 20:11:45 +0000
Message-ID: <216673.rc1113522014@nixpkgs.nixlore.dev>
In-Reply-To: <216673.patch.1d9a8291340a@nixpkgs.nixlore.dev>
References: <216673@nixpkgs.nixlore.dev> <216673.patch.1d9a8291340a@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/216673#discussion_r1113522014
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/cardinal/default.nix b/pkgs/applications/audio/cardinal/default.nix
> @@ -11,51 +14,72 @@
> [...]
>  
> -  nativeBuildInputs = [ pkg-config ];
> +  nativeBuildInputs = [
> +    cmake
> +    file
> +    pkg-config
> +    makeWrapper
> +    mesa

it builds without mesa, please remove.
