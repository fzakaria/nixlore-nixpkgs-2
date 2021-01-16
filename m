From: "nh2" <nh2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Sat, 16 Jan 2021 20:25:34 +0000
Message-ID: <105739.rc559035950@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc558362621@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc558362621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r559035950
X-GitHub-Login: nh2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -40,7 +40,7 @@ in
>  
>        enableDocker = mkOption {

> It seems to give the illusion that a user only need set this to `true` to allow nomad to launch containers, and that isn't the case. You have to enable to docker task driver plugin.

@cpcloud For me it worked out of the box, I didn't have to enable a task driver plugin (as stated in https://github.com/NixOS/nixpkgs/pull/105739#issuecomment-759186552 with the config shown in there).
