From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cmctl: set passthru.updateScript option
Date: Mon, 24 Oct 2022 15:49:09 +0000
Message-ID: <197578.rc1003479927@nixpkgs.nixlore.dev>
In-Reply-To: <197578.patch.ef11d56895be@nixpkgs.nixlore.dev>
References: <197578@nixpkgs.nixlore.dev> <197578.patch.ef11d56895be@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197578#discussion_r1003479927
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/cmctl/default.nix b/pkgs/applications/networking/cluster/cmctl/default.nix
> @@ -25,6 +25,8 @@ buildGoModule rec {
>  
>    nativeBuildInputs = [ installShellFiles ];
>  
> +  passthru.updateScript = ./update.sh;

First, thanks for fixing this.

Sorry about the (likely annoying) minor feedback:

`passthru.updateScript` is usually added before meta. (To follow phases order)

Other than that, I suppose it will work. And I'm happy.

As I'm no longer a commiter (Issue 50105#issuecomment-1273053230), I won't be able to commit. (Sorry about that too.) But someone else can step up to get this going. No worry.
