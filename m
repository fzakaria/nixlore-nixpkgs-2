From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb/gerbera: Add release note information for 21.03
Date: Fri, 28 May 2021 00:35:17 +0000
Message-ID: <100348.rc641074425@nixpkgs.nixlore.dev>
In-Reply-To: <100348.patch.45148899f471@nixpkgs.nixlore.dev>
References: <100348@nixpkgs.nixlore.dev> <100348.patch.45148899f471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100348#discussion_r641074425
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -242,6 +242,24 @@
> [...]
> +       now using by default the new and maintained fork
> +       <literal>gerbera</literal> package instead of the unmaintained
> +       <literal>mediatomb</literal> package. If you want to keep the old
> +       behavior, you must declare it with:
> +       <programlisting>
> +       services.mediatomb.package = pkgs.mediatomb;
> +       </programlisting>
> +       One new option <literal>openFirewall<literal> has been introduced which

```suggestion
       One new option <literal>openFirewall</literal> has been introduced which
```
