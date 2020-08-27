From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/lib/test*: remove perl test driver
Date: Thu, 27 Aug 2020 17:46:57 +0000
Message-ID: <96396.rc478591730@nixpkgs.nixlore.dev>
In-Reply-To: <96396.rc477728477@nixpkgs.nixlore.dev>
References: <96396@nixpkgs.nixlore.dev> <96396.rc477728477@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96396#discussion_r478591730
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -982,6 +982,12 @@ services.transmission.settings.rpc-bind-address = "0.0.0.0";
> [...]
>      </para>
>     </listitem>
> +   <listitem>
> +    <para>
> +     Following its deprecation in 20.03, the Perl NixOS test driver has been removed.
> +     All remaining tests have been ported to the Python test framework.
> +    </para>
> +   </listitem>

Updated.
