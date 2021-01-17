From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nomad: init
Date: Sun, 17 Jan 2021 21:59:02 +0000
Message-ID: <105739.rc559244603@nixpkgs.nixlore.dev>
In-Reply-To: <105739.rc558362621@nixpkgs.nixlore.dev>
References: <105739@nixpkgs.nixlore.dev> <105739.rc558362621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105739#discussion_r559244603
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/nomad.nix b/nixos/modules/services/networking/nomad.nix
> @@ -40,7 +40,7 @@ in
>  
>        enableDocker = mkOption {

@nh2 I agree with you. `enableDocker = true` seems like the right default.
