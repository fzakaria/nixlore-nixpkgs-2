From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Tue, 15 Sep 2020 07:25:25 +0000
Message-ID: <97856.rc488444754@nixpkgs.nixlore.dev>
In-Reply-To: <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r488444754
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -221,4 +179,73 @@ done
> [...]
> +     <varname>buildFlagsArray</varname> and <varname>buildFlags</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      These attributes set build flags supported by <varname>go</varname>'s commands such as <varname>go install</varname> and <varname>go build</varname>. We recommend to use <varname>buildFlagsArray</varname>. The most common usecase of these attributes, is to make the resulting executable aware of it's own version, or alike. For example:
> +     </para>
> +     <example xml:id='ex-goBuildFlags-nospaces'>
> +      <title>buildFlagsArray snippet</title>

```suggestion
      <title>buildFlagsArray example</title>
```
