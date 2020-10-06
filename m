From: "timokau" <timokau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] mediatomb: Improve service + add gerbera support and tests
Date: Tue, 06 Oct 2020 08:38:08 +0000
Message-ID: <93450.rc500102572@nixpkgs.nixlore.dev>
In-Reply-To: <93450.patch.a007e07abb46@nixpkgs.nixlore.dev>
References: <93450@nixpkgs.nixlore.dev> <93450.patch.a007e07abb46@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93450#discussion_r500102572
X-GitHub-Login: timokau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -743,6 +766,23 @@ CREATE ROLE postgres LOGIN SUPERUSER;
> [...]
> +       service instead of the unmaintained <literal>mediatomb</literal>
> +       package. If you want to keep the old behavior, you must declare it with:
> +       <programlisting>
> +       services.mediatomb.package = pkgs.mediatomb;
> +       </programlisting>
> +       One new option <literal>openFirewall<literal> has been introduced which
> +       defaults to false. If you relied on the service to open the firewall
> +       rules itself, you should now declare it with:

```suggestion
       itself, you should now declare it with:
```

(I think it should either be "open the firewall" or "add the firewall rules", but not a combination of both).
