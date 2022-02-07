From: "cheriimoya" <cheriimoya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] nixos/systemd: Implement reload triggers
Date: Mon, 07 Feb 2022 17:13:54 +0000
Message-ID: <157329.rc800878478@nixpkgs.nixlore.dev>
In-Reply-To: <157329.patch.b5b3ee4f7884@nixpkgs.nixlore.dev>
References: <157329@nixpkgs.nixlore.dev> <157329.patch.b5b3ee4f7884@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/157329#discussion_r800878478
X-GitHub-Login: cheriimoya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -42,6 +42,14 @@
> [...]
>          </para>
>        </listitem>
> +      <listitem>
> +        <para>
> +          systemd services can now set
> +          <link linkend="opt-systemd.services">systemd.services.&lt;name&gt;.reloadTriggers</link>
> +          instead of <literal>reloadIfChanged</literal> for a more
> +          granular distiction between reloads and restarts.

```suggestion
          granular distinction between reloads and restarts.
```
