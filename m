From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Tue, 15 Sep 2020 07:25:18 +0000
Message-ID: <97856.rc488444682@nixpkgs.nixlore.dev>
In-Reply-To: <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r488444682
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -221,4 +179,73 @@ done
> [...]
> +  <variablelist>
> +   <varlistentry xml:id="var-go-buildFlagsArray">
> +    <term>
> +     <varname>buildFlagsArray</varname> and <varname>buildFlags</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      These attributes set build flags supported by <varname>go</varname>'s commands such as <varname>go install</varname> and <varname>go build</varname>. We recommend to use <varname>buildFlagsArray</varname>. The most common usecase of these attributes, is to make the resulting executable aware of it's own version, or alike. For example:

```suggestion
      These attributes set build flags supported by <varname>go build</varname>. We recommend using <varname>buildFlagsArray</varname>. The most common use case of these attributes is to make the resulting executable aware of its own version. For example:
```
