From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Wed, 07 Oct 2020 11:56:38 +0000
Message-ID: <93450.rc500952027@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.a007e07abb46@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.a007e07abb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500952027
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -226,7 +226,30 @@ GRANT ALL PRIVILEGES ON *.* TO 'mysql'@'localhost' WITH GRANT OPTION;
> [...]
> -  </itemizedlist>
> +   <listitem>
> +     <para>
> +       The <link linked="opt-services.mediatomb">mediatomb service</link>
> +       declares new options. It also and adapt existing options so the
> +       configuration generation is lazy. The existing option
> +       <literal>customCfg</literal> (defaults to false), when enabled, stops
> +       the service configuration generation completely. As it then expects the

```suggestion
       the service configuration generation completely. It then expects the
```
