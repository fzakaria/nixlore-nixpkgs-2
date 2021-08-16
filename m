From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] wireguard maintenance (Summer of Nix issue 63)
Date: Mon, 16 Aug 2021 13:41:01 +0000
Message-ID: <133763.rc689547612@nixpkgs.nixlore.dev>
In-Reply-To: <133763.rc688571492@nixpkgs.nixlore.dev>
References: <133763@nixpkgs.nixlore.dev> <133763.rc688571492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/133763#discussion_r689547612
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/wireguard-go/default.nix b/pkgs/tools/networking/wireguard-go/default.nix
> @@ -2,17 +2,15 @@
>  
>  buildGoPackage rec {

Yes I dislike this FOD-approach as well, but since the code generator starts causing issues, let's be pragmatic here and use `buildGoModule`. Also, what's the PR's title supposed to tell?
