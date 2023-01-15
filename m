From: "mohe2015" <mohe2015@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wordpress: remove bundled plugins and themes
Date: Sun, 15 Jan 2023 12:42:57 +0000
Message-ID: <210873.rc1070583315@nixpkgs.nixlore.dev>
In-Reply-To: <210873.patch.64f3a304dbe6@nixpkgs.nixlore.dev>
References: <210873@nixpkgs.nixlore.dev> <210873.patch.64f3a304dbe6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210873#discussion_r1070583315
X-GitHub-Login: mohe2015
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2305.section.md b/nixos/doc/manual/release-notes/rl-2305.section.md
> @@ -59,6 +59,8 @@ In addition to numerous new and upgraded packages, this release has the followin
>  
>  - The [services.unifi-video.openFirewall](#opt-services.unifi-video.openFirewall) module option default value has been changed from `true` to `false`. You will need to explicitly set this option to `true`, or configure your firewall.
>  
> +- The `wordpress` derivation no longer contains any builtin plugins or themes; these can be found in `wordpressPackages.{plugins,themes}`, respectively.

Maybe word that even more explicit? Something like
"The `wordpress` derivation no longer contains any builtin plugins or themes. If you need them you have to add them back to prevent your site from breaking. You can find them in `wordpressPackages.{plugins,themes}`.
