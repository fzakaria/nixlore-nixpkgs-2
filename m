From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] opensmtpd-filter-rspamd: init at 0.1.7
Date: Tue, 18 May 2021 01:09:38 +0000
Message-ID: <122823.rc633961993@nixpkgs.nixlore.dev>
In-Reply-To: <122823.patch.419daaab2750@nixpkgs.nixlore.dev>
References: <122823@nixpkgs.nixlore.dev> <122823.patch.419daaab2750@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122823#discussion_r633961993
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/servers/mail/opensmtpd/filter-rspamd.nix b/pkgs/servers/mail/opensmtpd/filter-rspamd.nix
> @@ -0,0 +1,29 @@
> [...]
> +    homepage = "https://github.com/poolpOrg/filter-rspamd";
> +    description = "OpenSMTPD filter integration for the Rspamd daemon";
> +    license = licenses.isc;
> +    maintainers = with maintainers; [ Flakebi ];
> +  };
> +  passthru.tests = {
> +    opensmtpd-rspamd-integration = nixosTests.opensmtpd-rspamd;
> +  };

```suggestion
  passthru.tests = {
    opensmtpd-rspamd-integration = nixosTests.opensmtpd-rspamd;
  };

  meta = with lib; {
    homepage = "https://github.com/poolpOrg/filter-rspamd";
    description = "OpenSMTPD filter integration for the Rspamd daemon";
    license = licenses.isc;
    maintainers = with maintainers; [ Flakebi ];
  };
```
