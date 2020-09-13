From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Sun, 13 Sep 2020 13:04:44 +0000
Message-ID: <97856.rc487527314@nixpkgs.nixlore.dev>
In-Reply-To: <97856.rc487476322@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.rc487476322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r487527314
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -221,4 +221,34 @@ done
>  </screen>
>    </para>
>   </section>
> + <section xml:id="ssec-go-common-attributes">
> +  <title>Attributes used by the builders</title>
> +   <para>Both <link xlink:href="#ssec-go-modules"><varname>buildGoModule</varname></link> and <link xlink:href="#ssec-go-modules"><varname>buildGoPackage</varname></link> Read the attributes <varname>buildFlagsArray</varname> and <varname>buildFlags</varname> to set build flags supported by <varname>go</varname>'s commands such as <varname>go install</varname> and <varname>go build</varname>. Usually, you'd want to use one of the attributes to make the resulting executable aware of it's own version, or alike. For example:</para>

I think it'd be a lie to not mention `buildFlags` at all, unless we also remove it from the builder. However, we can recommend in the docs to use the array.
