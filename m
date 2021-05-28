From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 28 May 2021 02:00:19 +0000
Message-ID: <124602.rc641131791@nixpkgs.nixlore.dev>
In-Reply-To: <124602@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r641131791
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/installation/installing.xml b/nixos/doc/manual/installation/installing.xml
> @@ -469,15 +470,10 @@ Retype new UNIX password: ***</screen>
> [...]
> -    <para>
> -     You’ll probably want to create some user accounts as well, which can be
> -     done with <command>useradd</command>:
> -<screen>
> -<prompt>$ </prompt>useradd -c 'Eelco Dolstra' -m eelco
> -<prompt>$ </prompt>passwd eelco</screen>
> +     Use your declared user account to log in. If you didn't declared one,
> +     you should still be able to log in using <literal>root</literal> user.

Maybe add a sentence like “Note that some graphical display managers like SDDM do not allow root login by default so you might need to switch to TTY.”

That would check all the points on the issue (except for phasing out root login but that probably deserves an issue of its own).
