From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] nixos/plasma: use upstream xsession/wayland files
Date: Thu, 16 Sep 2021 18:19:08 +0000
Message-ID: <100057.rc710366088@nixpkgs.nixlore.dev>
In-Reply-To: <100057@nixpkgs.nixlore.dev>
References: <100057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100057#discussion_r710366088
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2105.xml b/nixos/doc/manual/release-notes/rl-2105.xml
> @@ -91,6 +96,12 @@
>    </para>
> 
>    <itemizedlist>
> +   <listitem>
> +    <para>
> +     The X11 Plasma session name is now <literal>plasma</literal>, not <literal>plasma5</literal>.

Please add in code the rename so that people with aliases enabled don't need to do anything.
