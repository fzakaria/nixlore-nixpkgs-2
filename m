From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/usbguard: rework
Date: Wed, 29 Jul 2020 22:38:15 +0000
Message-ID: <93702.rc462630186@nixpkgs.nixlore.dev>
In-Reply-To: <93702.rc462601975@nixpkgs.nixlore.dev>
References: <93702@nixpkgs.nixlore.dev> <93702.rc462601975@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93702#discussion_r462630186
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/security/usbguard.nix b/nixos/modules/services/security/usbguard.nix
> @@ -1,37 +1,39 @@
> [...]
> +  '';
> +
> +  daemonConfFile = pkgs.writeText "usbguard-daemon-conf" daemonConf;
> +
> +in
> +{
>  
>    ###### interface

Hmm... further to this we will need an entry in the release notes as this is a breaking change.
