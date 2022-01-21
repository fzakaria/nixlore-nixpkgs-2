From: "ius" <ius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] treewide: remove obsolete kernel version checks
Date: Fri, 21 Jan 2022 22:13:26 +0000
Message-ID: <156051.rc790028494@nixpkgs.nixlore.dev>
In-Reply-To: <156051.patch.1011382051d6@nixpkgs.nixlore.dev>
References: <156051@nixpkgs.nixlore.dev> <156051.patch.1011382051d6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/156051#discussion_r790028494
X-GitHub-Login: ius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/tasks/network-interfaces.nix b/nixos/modules/tasks/network-interfaces.nix
> @@ -1327,20 +1327,13 @@ in
>  
>      # Capabilities won't work unless we have at-least a 4.3 Linux

I guess you can get rid of this comment as well.
