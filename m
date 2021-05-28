From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mediatomb/gerbera: Add release note information for 21.03
Date: Fri, 28 May 2021 00:30:56 +0000
Message-ID: <100348.rc641073175@nixpkgs.nixlore.dev>
In-Reply-To: <100348.patch.45148899f471@nixpkgs.nixlore.dev>
References: <100348@nixpkgs.nixlore.dev> <100348.patch.45148899f471@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100348#discussion_r641073175
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -707,6 +725,28 @@ environment.systemPackages = [
>       All services should use <xref linkend="opt-systemd.services._name_.startLimitIntervalSec" /> or <literal>StartLimitIntervalSec</literal> in <xref linkend="opt-systemd.services._name_.unitConfig" /> instead.
>      </para>
>     </listitem>
> +   <listItem>
> +     <para>
> +       The <link linked="opt-services.mediatomb">mediatomb service</link>

```suggestion
       The <literal>mediatomb</literal> service
```
