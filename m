From: "Mindavi" <Mindavi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixVersions.unstable: pre20220512 -> pre20220530
Date: Mon, 30 May 2022 21:28:36 +0000
Message-ID: <175492.rc885083779@nixpkgs.nixlore.dev>
In-Reply-To: <175492.rc885039979@nixpkgs.nixlore.dev>
References: <175492@nixpkgs.nixlore.dev> <175492.rc885039979@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/175492#discussion_r885083779
X-GitHub-Login: Mindavi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/package-management/nix/default.nix b/pkgs/tools/package-management/nix/default.nix
> @@ -87,14 +87,15 @@ in lib.makeExtensible (self: {
>  
>    stable = self.nix_2_8;
>  
> +  # remember to backport updates to the stable branch!

For unstable it might make sense?
