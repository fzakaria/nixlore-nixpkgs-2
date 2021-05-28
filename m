From: "misuzu" <misuzu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos-install: ask which admin account to set password for
Date: Fri, 28 May 2021 07:08:01 +0000
Message-ID: <124602.rc641319349@nixpkgs.nixlore.dev>
In-Reply-To: <124602.rc641131791@nixpkgs.nixlore.dev>
References: <124602@nixpkgs.nixlore.dev> <124602.rc641131791@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124602#discussion_r641319349
X-GitHub-Login: misuzu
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

Done! Thanks for the suggestion!
