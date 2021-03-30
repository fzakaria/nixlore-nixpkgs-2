From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages: 5.4 -> 5.10
Date: Tue, 30 Mar 2021 20:01:20 +0000
Message-ID: <117961.rc604393647@nixpkgs.nixlore.dev>
In-Reply-To: <117961.patch.cf0f48e1d8c6@nixpkgs.nixlore.dev>
References: <117961@nixpkgs.nixlore.dev> <117961.patch.cf0f48e1d8c6@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117961#discussion_r604393647
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -23,6 +23,9 @@
>       Support is planned until the end of December 2021, handing over to 21.11.
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>Linux kernel was updated to the 5.10 LTS series.</para>

The *default* kernel was. A minor distinction, but that word shows how the power is in the hands of our end-users!
```suggestion
    <para>The default Linux kernel was updated to the 5.10 LTS series, coming from the 5.4 LTS series.</para>
```
See also a previous release note:

 - https://github.com/NixOS/nixpkgs/blob/6839ce74dfe9ceb7a385fb14ea91763c673c138b/nixos/doc/manual/release-notes/rl-2003.xml#L30
 - https://github.com/NixOS/nixpkgs/blob/6839ce74dfe9ceb7a385fb14ea91763c673c138b/nixos/doc/manual/release-notes/rl-2003.xml#L43

Though I guess the actual final form of the release notes will be up to the release managers :).
