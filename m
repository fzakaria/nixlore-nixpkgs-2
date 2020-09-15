From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Tue, 15 Sep 2020 07:29:24 +0000
Message-ID: <97856.rc488447147@nixpkgs.nixlore.dev>
In-Reply-To: <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r488447147
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -221,4 +179,73 @@ done
> [...]
> +   </varlistentry>
> +   <varlistentry xml:id="var-go-deleteVendor">
> +    <term>
> +     <varname>deleteVendor</varname>
> +    </term>
> +    <listitem>
> +     <para>
> +      Removes the pre-existing vendor directory and fetches the dependencies. This should only be used if the dependencies included in the vendor folder are broken or incomplete.

This no longer applies to either.

```suggestion
      Removes the pre-existing vendor directory. This should only be used if the dependencies included in the vendor folder are broken or incomplete.
```
