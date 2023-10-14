From: "aanderse" <aanderse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/prosody: rewrite module
Date: Sat, 14 Oct 2023 12:46:42 +0000
Message-ID: <260006.rc1359372667@nixpkgs.nixlore.dev>
In-Reply-To: <260006.rc1359230470@nixpkgs.nixlore.dev>
References: <260006@nixpkgs.nixlore.dev> <260006.rc1359230470@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260006#discussion_r1359372667
X-GitHub-Login: aanderse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/prosody.nix b/nixos/modules/services/networking/prosody.nix
> @@ -1,887 +1,675 @@
> [...]
> 
> -      s2s_secure_domains = ${toLua cfg.s2sSecureDomains}
> -
> -      authentication = ${toLua cfg.authentication}
> -
> -      http_interfaces = ${toLua cfg.httpInterfaces}
> -
> -      https_interfaces = ${toLua cfg.httpsInterfaces}

I explicitly tried to dump our defaults when they match upstream in the spirit of RFC42. These are the upstream defaults so all good here 👍
