From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 19.0.1 -> 19.0.3, deprecate/remove older versions
Date: Sun, 27 Sep 2020 17:03:57 +0000
Message-ID: <98333.rc495593297@nixpkgs.nixlore.dev>
In-Reply-To: <98333.patch.6b48deee5485@nixpkgs.nixlore.dev>
References: <98333@nixpkgs.nixlore.dev> <98333.patch.6b48deee5485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98333#discussion_r495593297
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -834,6 +834,31 @@ CREATE ROLE postgres LOGIN SUPERUSER;
> [...]
> +        From <package>nextcloud17</package> you have to upgrade to <package>nextcloud18</package> first as
> +        Nextcloud doesn't allow going multiple major revisions forward in a single upgrade. This is possible
> +        by setting <xref linkend="opt-services.nextcloud.package" /> to <package>nextcloud18</package>.
> +       </para>
> +      </listitem>
> +      <listitem>
> +       <para>
> +        From <package>nextcloud18</package> it's possible to directly upgrade to <package>nextcloud19</package>

```suggestion
        From <package>nextcloud18</package>, it's possible to directly upgrade to <package>nextcloud19</package>
```
