From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ruby: Make it possible for it to not reference cc at all
Date: Mon, 09 Nov 2020 10:03:29 +0000
Message-ID: <90151.rc519687260@nixpkgs.nixlore.dev>
In-Reply-To: <90151.rc519516406@nixpkgs.nixlore.dev>
References: <90151@nixpkgs.nixlore.dev> <90151.rc519516406@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/90151#discussion_r519687260
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -867,6 +867,18 @@ php.override {
> [...]
> +   <listitem>
> +     <para>
> +       <literal>rubyMinimal</literal> was removed due to being unused and
> +       unusable. The default ruby interpreter includes JIT support, which makes
> +       it reference it's compiler. Since JIT support is probably needed by some
> +       Gems, it was decided to enable this feature with all cc references by
> +       default, and allow to build a Ruby derivation without references to cc,
> +       by setting <literal>JitSupport = false;</literal> in an overlay. See

Right. I also rebased once more to put the release notes into rl-2103.xml.
