From: "andir" <andir@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/tests/test-driver: add shell_interact
Date: Wed, 02 Jun 2021 12:55:02 +0000
Message-ID: <125372.rc643933215@nixpkgs.nixlore.dev>
In-Reply-To: <125372.patch.287144273162@nixpkgs.nixlore.dev>
References: <125372@nixpkgs.nixlore.dev> <125372.patch.287144273162@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/125372#discussion_r643933215
X-GitHub-Login: andir
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/writing-nixos-tests.xml b/nixos/doc/manual/development/writing-nixos-tests.xml
> @@ -436,6 +436,17 @@ machine.systemctl("list-jobs --no-pager", "any-user") # spawns a shell for `any-
> [...]
> +   <varlistentry>
> +    <term>
> +     <methodname>shell_interact</methodname>
> +    </term>
> +    <listitem>
> +     <para>
> +      Allows you to directly interact with the guest shell.
> +      This should only be used during test development, not in production tests.

Perhaps mention:
```
Killing the interactive session with ctrl-d or ctrl-c also ends the guest session.
```
