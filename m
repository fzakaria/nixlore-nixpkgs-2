From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] nixos/*: (maybe) finish description markdown conversion
Date: Wed, 31 Aug 2022 14:42:31 +0000
Message-ID: <188993.rc959675682@nixpkgs.nixlore.dev>
In-Reply-To: <188993.patch.1d41cff3dc4c@nixpkgs.nixlore.dev>
References: <188993@nixpkgs.nixlore.dev> <188993.patch.1d41cff3dc4c@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188993#discussion_r959675682
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/modules/services/networking/3proxy.nix b/nixos/modules/services/networking/3proxy.nix
> @@ -18,26 +18,26 @@ in {
> [...]
>            test1:CR:$1$tFkisVd2$1GA8JXkRmTXdLDytM/i3a1
>            test2:CR:$1$rkpibm5J$Aq1.9VtYAn0JrqZ8M.1ME.
> -        </programlisting>
> +        ```
>          You can generate md5-crypted passwords via https://unix4lyfe.org/crypt/
>          Note that htpasswd tool generates incompatible md5-crypted passwords.
> -        Consult <link xlink:href="https://github.com/z3APA3A/3proxy/wiki/How-To-(incomplete)#USERS">documentation</link> for more information.
> +        Consult [documentation](https://github.com/z3APA3A/3proxy/wiki/How-To-(incomplete)#USERS) for more information.

This might be problematic in some markdown processors including the official commonmark one: https://babelmark.github.io/?text=%5Bdocumentation%5D(https%3A%2F%2Fgithub.com%2Fz3APA3A%2F3proxy%2Fwiki%2FHow-To-(incomplete)%23USERS

The parens should be urlencoded `https://github.com/3proxy/3proxy/wiki/How-To-%28incomplete%29#USERS`
