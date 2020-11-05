From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] doc/nixos: Explain better NixOS specific Systemd stuff
Date: Thu, 05 Nov 2020 13:20:54 +0000
Message-ID: <98661.rc518044674@nixpkgs.nixlore.dev>
In-Reply-To: <98661.patch.8716b71ea632@nixpkgs.nixlore.dev>
References: <98661@nixpkgs.nixlore.dev> <98661.patch.8716b71ea632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98661#discussion_r518044674
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/administration/service-mgmt.xml b/nixos/doc/manual/administration/service-mgmt.xml
> @@ -62,11 +69,72 @@ Jan 07 15:55:57 hagbard systemd[1]: Started PostgreSQL Server.
> [...]
> +<xref linkend="opt-systemd.packages"/> = [ pkgs.packagekit ];
> +</programlisting>
> +  </para>
> +  <para>
> +   Usually NixOS modules written by the community do the above, plus take care of
> +   other details. If a module was written for a service you are interested in,
> +   you'd probably need only to use
> +   <literal>services.#name#.enable = true;<literal>. These services are defined

```suggestion
   <literal>services.#name#.enable = true;</literal>. These services are defined
```
