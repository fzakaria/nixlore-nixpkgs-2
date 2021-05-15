From: "Ekleog" <Ekleog@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-rspamd: init at 0.1.7
Date: Sat, 15 May 2021 19:49:19 +0000
Message-ID: <122823.rc632999038@nixpkgs.nixlore.dev>
In-Reply-To: <122823.patch.419daaab2750@nixpkgs.nixlore.dev>
References: <122823@nixpkgs.nixlore.dev> <122823.patch.419daaab2750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122823#discussion_r632999038
X-GitHub-Login: Ekleog
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/filter-rspamd.nix b/pkgs/servers/mail/opensmtpd/filter-rspamd.nix
> @@ -0,0 +1,26 @@
> [...]
> +
> +  vendorSha256 = "sNF2c+22FMvKoROkA/3KtSnRdJh4YZLaIx35HD896HI=";
> +
> +  meta = with lib; {
> +    homepage = "https://github.com/poolpOrg/filter-rspamd";
> +    description = "OpenSMTPD filter integration for the Rspamd daemon";
> +    license = licenses.isc;
> +    platforms = platforms.linux;

Is this actually a meaningful restriction? I'd guess it would probably work on non-linux platforms (thinking of openbsd first and foremost)
