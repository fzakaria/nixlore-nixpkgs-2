From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/snapserver: don't open ports by default
Date: Tue, 18 Jan 2022 19:51:30 +0000
Message-ID: <155424.rc787100240@nixpkgs.nixlore.dev>
In-Reply-To: <155424.rc786318353@nixpkgs.nixlore.dev>
References: <155424@nixpkgs.nixlore.dev> <155424.rc786318353@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155424#discussion_r787100240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -564,6 +564,14 @@
> [...]
>          </itemizedlist>
>        </listitem>
> +      <listitem>
> +        <para>
> +          The option <literal>services.snapserver.openFirewall</literal>
> +          will no longer default to <literal>true</literal> starting
> +          with NixOS 22.11. Enable it explicitly if you need to control
> +          Snapserver remotely.

https://github.com/NixOS/nixpkgs/blob/16f6057072e80c64591c09acddc096068015408a/nixos/modules/services/audio/snapserver.nix#L313-L316

The changelog description is not correct, given that also audio streaming is controlled by this option.
