From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/nextcloud: add some notes for `Error: Command "upgrade" is not defined.`
Date: Tue, 31 Aug 2021 15:36:22 +0000
Message-ID: <135958.rc699446093@nixpkgs.nixlore.dev>
In-Reply-To: <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
References: <135958@nixpkgs.nixlore.dev> <135958.patch.767bb4e4bbb9@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135958#discussion_r699446093
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/web-apps/nextcloud.xml b/nixos/modules/services/web-apps/nextcloud.xml
> @@ -84,47 +84,93 @@
> [...]
> +     and can cause unwanted side-effects!</para>
> +    </warning>
> +   </listitem>
> +   <listitem>
> +    <formalpara>
> +     <title>Multiple version upgrades</title>
> +     <para>
> +      Nextcloud doesn't allow to move more than one major-version forward. If you're e.g. on


I would write it this way.

```suggestion
      Nextcloud doesn't allow to move more than one major-version forward. E.g., if you're on
```

I guess that's one for a native speaker.
