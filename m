From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] inboxer: remove
Date: Tue, 01 Dec 2020 20:25:11 +0000
Message-ID: <105613.rc533698883@nixpkgs.nixlore.dev>
In-Reply-To: <105613.rc533697108@nixpkgs.nixlore.dev>
References: <105613@nixpkgs.nixlore.dev> <105613.rc533697108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105613#discussion_r533698883
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/top-level/all-packages.nix b/pkgs/top-level/all-packages.nix
> @@ -4779,7 +4779,7 @@ in
>  
>    inadyn = callPackage ../tools/networking/inadyn { };
>  
> -  inboxer = callPackage ../applications/networking/mailreaders/inboxer { };
> +  inboxer = throw ''inboxer has been removed as it is no longer maintained and no longer works as Google shut down the inbox service this package wrapped.''

fixed
