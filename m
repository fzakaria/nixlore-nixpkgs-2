From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] freeipa: init at 4.10.1
Date: Wed, 21 Dec 2022 22:21:21 +0000
Message-ID: <207115.rc1054886549@nixpkgs.nixlore.dev>
In-Reply-To: <207115.r1226811774@nixpkgs.nixlore.dev>
References: <207115@nixpkgs.nixlore.dev> <207115.r1226811774@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207115#discussion_r1054886549
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/config/ipa.nix b/nixos/modules/config/ipa.nix
> @@ -0,0 +1,241 @@
> [...]
> +        cat <<EOF
> +
> +In order to complete FreeIPA integration, please join the domain by completing the following steps:
> +1. Authenticate as an IPA user authorized to join new hosts, e.g. kinit admin@${cfg.realm}
> +2. Join the domain and obtain the keytab file: ipa-join
> +3. Install the keytab file: sudo install -m 600 krb5.keytab /etc/
> +
> +EOF

If you use nixpkgs-fmt then this will be intended

```suggestion
      In order to complete FreeIPA integration, please join the domain by completing the following steps:
      1. Authenticate as an IPA user authorized to join new hosts, e.g. kinit admin@${cfg.realm}
      2. Join the domain and obtain the keytab file: ipa-join
      3. Install the keytab file: sudo install -m 600 krb5.keytab /etc/
EOF
```
