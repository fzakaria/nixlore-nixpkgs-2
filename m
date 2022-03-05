From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/k3s: enable enableUnifiedCgroupHierarchy
Date: Sat, 05 Mar 2022 11:57:14 +0000
Message-ID: <162866.rc820089068@nixpkgs.nixlore.dev>
In-Reply-To: <162866.patch.e6d1c597f137@nixpkgs.nixlore.dev>
References: <162866@nixpkgs.nixlore.dev> <162866.patch.e6d1c597f137@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162866#discussion_r820089068
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -364,6 +364,20 @@
> [...]
> +      <listitem>
> +        <para>
> +          <literal>services.k3s.enable</literal> no longer implies
> +          <literal>systemd.enableUnifiedCgroupHierarchy</literal>, and
> +          will default to the <quote>systemd</quote> cgroup driver when
> +          using <literal>services.k3s.docker = true</literal>. This
> +          change may require a reboot to take effect, and k3s may not be
> +          able to run if the boot cgroup heirarchy does not match its

```suggestion
          able to run if the boot cgroup hierarchy does not match its
```
