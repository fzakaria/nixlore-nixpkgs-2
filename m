From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xserver: use modern video drivers
Date: Mon, 01 Feb 2021 14:06:09 +0000
Message-ID: <111551.rc567849570@nixpkgs.nixlore.dev>
In-Reply-To: <111551.rc567836378@nixpkgs.nixlore.dev>
References: <111551@nixpkgs.nixlore.dev> <111551.rc567836378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/111551#discussion_r567849570
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -466,6 +466,11 @@ self: super:
>       ALSA OSS emulation (<varname>sound.enableOSSEmulation</varname>) is now disabled by default.
>      </para>
>     </listitem>
> +   <listitem>
> +     <para>
> +       <xref linkend="opt-services.xserver.videoDrivers" /> no longer uses the deprecated <literal>cirrus</literal> and <literal>vesa</literal> device dependent X drivers by default. It also enables both amdgpu and nouveau drivers by default now.
> +     </para>
> +   </listitem>

Just add `<literal>amdgpu</literal>` and `<literal>nouveau</literal>` and you're good to go.
