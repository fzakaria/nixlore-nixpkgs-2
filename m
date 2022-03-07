From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/13] stdenv.mkDerivation: overlay style overridable recursive attributes
Date: Mon, 07 Mar 2022 13:39:01 +0000
Message-ID: <119942.rc820710941@nixpkgs.nixlore.dev>
In-Reply-To: <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
References: <119942@nixpkgs.nixlore.dev> <119942.patch.0e00acafe9dc@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119942#discussion_r820710941
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml b/nixos/doc/manual/from_md/release-notes/rl-2205.section.xml
> @@ -25,6 +25,33 @@
> [...]
> +          packaging configuration to be overridden in a consistent
> +          manner by providing an alternative to
> +          <literal>rec {}</literal> syntax.
> +        </para>
> +        <para>
> +          Additionally, <literal>passthru</literal> can now reference
> +          <literal>finalAttrs.public</literal> containing the final
> +          package, including attributes such as the output paths and

Reading this now, I agree with @lilyball  that `package` or `finalPackage` would be a better name for this attribute.
