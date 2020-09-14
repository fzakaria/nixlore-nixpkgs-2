From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Introduce `types.anything`
Date: Mon, 14 Sep 2020 13:31:47 +0000
Message-ID: <97119.rc487915024@nixpkgs.nixlore.dev>
In-Reply-To: <97119.patch.310699319b42@nixpkgs.nixlore.dev>
References: <97119@nixpkgs.nixlore.dev> <97119.patch.310699319b42@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97119#discussion_r487915024
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/development/option-types.xml b/nixos/doc/manual/development/option-types.xml
> @@ -21,6 +21,16 @@
> [...]
>    <variablelist>
> +   <varlistentry>
> +    <term>
> +     <varname>types.anything</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      A type that accepts any value and merges attribute sets together.

I would give some more explanation and examples here. At least one working and one failing example. Nothing is truly trivial for every reader :)
