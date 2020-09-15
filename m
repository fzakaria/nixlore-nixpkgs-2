From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Tue, 15 Sep 2020 07:27:36 +0000
Message-ID: <97856.rc488446098@nixpkgs.nixlore.dev>
In-Reply-To: <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.patch.2b35327f2b13@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r488446098
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -221,4 +179,73 @@ done
> [...]
> +    "-ldflags=-X main.Version=${version} -X main.Commit=${version}" <co xml:id='ex-goBuildFlags-1' />
> +  ];
> +</programlisting>
> +     </example>
> +     <calloutlist>
> +      <callout arearefs='ex-goBuildFlags-1'>
> +       <para>
> +        Note how no single quotes are needed!

```suggestion
        Note: single quotes are not needed.
```
