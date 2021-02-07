From: "Mic92" <Mic92@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/nix-gc: add persistent and randomizeDelaySec options
Date: Sun, 07 Feb 2021 07:51:13 +0000
Message-ID: <107959.rc571574129@nixpkgs.nixlore.dev>
In-Reply-To: <107959@nixpkgs.nixlore.dev>
References: <107959@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107959#discussion_r571574129
X-GitHub-Login: Mic92
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -666,6 +666,13 @@ self: super:
> [...]
>     </listitem>
> +   <listitem>
> +    <para>
> +     The nix-gc service now accepts randomizedDelaySec (default: 0) and persistent (default: true) parameters.
> +     By default nix-gc will now run immediately if it would have been triggered at least
> +     once during the time when the timer was inactive.
> +    </para>
> +   </listitem

I messed up here:
```suggestion
   </listitem>
```
