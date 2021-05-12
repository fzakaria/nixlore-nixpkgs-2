From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-rspamd: init at 0.1.7
Date: Wed, 12 May 2021 21:14:18 +0000
Message-ID: <122403.rc631406550@nixpkgs.nixlore.dev>
In-Reply-To: <122403.patch.8ed5344377b8@nixpkgs.nixlore.dev>
References: <122403@nixpkgs.nixlore.dev> <122403.patch.8ed5344377b8@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122403#discussion_r631406550
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/filter-rspamd.nix b/pkgs/servers/mail/opensmtpd/filter-rspamd.nix
> @@ -0,0 +1,21 @@
> [...]
> +  };
> +
> +  vendorSha256 = "0wp87lziry8x4gd94qbqk1sd2admrbyh790kl75cn55nxmrpdldh";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/poolpOrg/filter-rspamd";
> +    description = "OpenSMTPD filter integration for the Rspamd daemon";
> +    license = licenses.isc;

Missing maintainer.
