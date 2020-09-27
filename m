From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nextcloud: 19.0.1 -> 19.0.3, deprecate/remove older versions
Date: Sun, 27 Sep 2020 16:38:45 +0000
Message-ID: <98333.rc495590862@nixpkgs.nixlore.dev>
In-Reply-To: <98333.patch.6b48deee5485@nixpkgs.nixlore.dev>
References: <98333@nixpkgs.nixlore.dev> <98333.patch.6b48deee5485@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98333#discussion_r495590862
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -834,6 +834,31 @@ CREATE ROLE postgres LOGIN SUPERUSER;
> [...]
> +   <listitem>
> +    <para>
> +     The package <package>nextcloud17</package> has been removed and <package>nextcloud18</package> was marked as insecure
> +     since both of them will <link xlink:href="https://docs.nextcloud.com/server/19/admin_manual/release_schedule.html">get out
> +     of maintenance</link> within the lifetime of 20.09.
> +    </para>
> +    <para>
> +     It's necessary now to upgrade to <package>nextcloud19</package>:

```suggestion
     It's necessary to upgrade to <package>nextcloud19</package>:
```
