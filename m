From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] deepin: register removal in release notes, aliases and module list
Date: Tue, 01 Sep 2020 03:32:05 +0000
Message-ID: <96879.rc480704865@nixpkgs.nixlore.dev>
In-Reply-To: <96879.patch.3b92996c0bbf@nixpkgs.nixlore.dev>
References: <96879@nixpkgs.nixlore.dev> <96879.patch.3b92996c0bbf@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96879#discussion_r480704865
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/nixos/doc/manual/release-notes/rl-2009.xml b/nixos/doc/manual/release-notes/rl-2009.xml
> @@ -997,6 +997,19 @@ services.transmission.settings.rpc-bind-address = "0.0.0.0";
> [...]
> +   <listitem>
> +    <para>
> +      The <literal>deepin</literal> package set has been removed from
> +      nixpkgs. This work was still in progress to package the
> +      <link xlink:href="https://www.deepin.org/en/dde/">Deepin Desktop Environment (DDE)</link>,
> +      including libraries, tools and applications, but still missing a
> +      service to lauch the desktop environment. It has shown to be a
> +      difficult task to complete, as discussed in

It has shown to no longer be a feasible goal due to reasons discussed in-
I think that's the more definitive conclusion to why we removed it.
