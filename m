From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nvidia-open: init at 515.43.04
Date: Fri, 13 May 2022 01:32:37 +0000
Message-ID: <172660.rc871930963@nixpkgs.nixlore.dev>
In-Reply-To: <172660.r971614151@nixpkgs.nixlore.dev>
References: <172660@nixpkgs.nixlore.dev> <172660.r971614151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172660#discussion_r871930963
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -2387,6 +2387,15 @@
> [...]
>        </listitem>
> +      <listitem>
> +        <para>
> +          <literal>hardware.nvidia</literal> has a new option
> +          <literal>open</literal> that can be used to opt in the
> +          opensource version of NVIDIA kernel driver. Note that the
> +          driver’s support for GeForce and Workstation GPUs is still
> +          alpha quality.

maybe we should also link to the official NIVIDA docs/announcement for more context
