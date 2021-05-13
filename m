From: "wizeman" <wizeman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-rspamd: init at 0.1.7
Date: Thu, 13 May 2021 13:40:02 +0000
Message-ID: <122403.rc631817398@nixpkgs.nixlore.dev>
In-Reply-To: <122403.rc631406550@nixpkgs.nixlore.dev>
References: <122403@nixpkgs.nixlore.dev> <122403.rc631406550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122403#discussion_r631817398
X-GitHub-Login: wizeman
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

Who should I add?
I'd prefer not to commit myself to maintaining this package (although, since I'm using it, if I do find an issue that affects me then I would do my best to fix it).
