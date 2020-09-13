From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Sun, 13 Sep 2020 03:40:08 +0000
Message-ID: <97856.rc487476287@nixpkgs.nixlore.dev>
In-Reply-To: <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r487476287
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -152,7 +152,7 @@ deis = buildGoPackage rec {
>      </callout>
>      <callout arearefs='ex-buildGoPackage-5'>
>       <para>
> -      <varname>buildFlags</varname> is a list of flags passed to the go build command.
> +       <varname>buildFlags</varname> is a list of flags passed to the go build command, explained with more examples <link xlink:href="#ssec-go-common-attributes">here</link>.

I'd remove this line and line 122 entirely and just have "Attributes used by the builders" section otherwise it still looks to be specific to `buildGoPackage`.

Later we could de-dupe `subPackages`, `deleteVendor` and add other common attrs (e.g. `excludedPackages`).
