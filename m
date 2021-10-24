From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/heisenbridge: Init
Date: Sun, 24 Oct 2021 21:34:48 +0000
Message-ID: <142758.rc735173469@nixpkgs.nixlore.dev>
In-Reply-To: <142758@nixpkgs.nixlore.dev>
References: <142758@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142758#discussion_r735173469
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2111.section.xml
> @@ -357,6 +357,13 @@
>            <link linkend="opt-services.multipath.enable">services.multipath</link>.
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          <link xlink:href="https://github.com/hifi/heisenbridge">heisenbridge</link>,
> +          a bouncer-style Matrix IRC bridge. Available as
> +          <link linkend="opt-services.heisenbridge.enable">services.heisenbridge</link>.

```suggestion
          <link linkend="options.html#opt-services.heisenbridge.enable">services.heisenbridge</link>.
```
the option you're (i'm guessing) trying to link to is in a different file, so it needs a qualifier. not entirely sure why that sometimes isn't necessary for other entries though. 🤔
