From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Provide NSS modules globally, make nscd unnecessary
Date: Wed, 22 Sep 2021 15:58:46 +0000
Message-ID: <138178.rc714090020@nixpkgs.nixlore.dev>
In-Reply-To: <138178.patch.82c748b8f954@nixpkgs.nixlore.dev>
References: <138178@nixpkgs.nixlore.dev> <138178.patch.82c748b8f954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/138178#discussion_r714090020
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -1055,6 +1055,36 @@ Superuser created successfully.
> [...]
> +          restarted, so they know how to pick up NSS modules from
> +          <literal>/run/nss-modules/lib</literal>.
> +        </para>
> +        <para>
> +          If you want to defer application restart to a later time,
> +          explicitly enable <literal>nscd</literal> via
> +          <literal>services.nscd.enable</literal> until the application
> +          restarts.

```suggestion
          restarts. This might also affect older application from earlier nixpkgs revisions that have been compiled with an older glibc.
```
