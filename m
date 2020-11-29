From: "xaverdh" <xaverdh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pulseaudio: 13.0 -> 14.0
Date: Sun, 29 Nov 2020 07:32:52 +0000
Message-ID: <105275.rc532168821@nixpkgs.nixlore.dev>
In-Reply-To: <105275.patch.d29428523eef@nixpkgs.nixlore.dev>
References: <105275@nixpkgs.nixlore.dev> <105275.patch.d29428523eef@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105275#discussion_r532168821
X-GitHub-Login: xaverdh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2103.xml b/nixos/doc/manual/release-notes/rl-2103.xml
> @@ -344,6 +344,23 @@
> [...]
> +    <para>
> +     GNOME users may wish to delete their <literal>~/.config/pulse</literal> due to the changes to stream routing
> +     logic. See <link xlink:href="https://gitlab.freedesktop.org/pulseaudio/pulseaudio/-/issues/832">PulseAudio bug 832</link>
> +     for more information.
> +    </para>
> +
> +    <para>
> +     Flat volumes are now disabled by default. They can be reenabled by adding <literal>flat-volumes = yes</literal>

Actually they were already disabled by default since dc923b6ad15dd60f4d18e5a8e3f7f211bc0246ff ?
(just not upstream)
