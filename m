From: "midchildan" <midchildan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] epgstation: 1.7.5 -> 2.6.20
Date: Sat, 12 Mar 2022 17:05:08 +0000
Message-ID: <159865.rc825325635@nixpkgs.nixlore.dev>
In-Reply-To: <159865.rc825324524@nixpkgs.nixlore.dev>
References: <159865@nixpkgs.nixlore.dev> <159865.rc825324524@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159865#discussion_r825325635
X-GitHub-Login: midchildan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -826,6 +826,58 @@
> [...]
> +          to v2, resulting in incompatible changes in the database
> +          scheme and configuration format.
> +        </para>
> +      </listitem>
> +      <listitem>
> +        <para>
> +          Some top-level settings under
> +          <link linkend="opt-services.epgstation.enable">services.epgstation</link>

That part refers to the `services.epgstation` module. But since I couldn't directly link to a module, I opted to link to the `enable` option instead.
