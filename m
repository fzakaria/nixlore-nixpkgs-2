From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Tue, 20 Apr 2021 13:35:11 +0000
Message-ID: <119731.rc616688791@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc615367755@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc615367755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r616688791
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,29 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +      version-check = runCommand "key-help" {} ''
> +        ${key}/bin/KeY --help | grep -Fw ${version}
> +        touch $out
> +      '';
> +    }
> +  }
> +};
> +in key

> So I wouldn't be too optimistic and would assume that it never actually happens in practice for the documentation we write today

I agree in general - here it just seemed like a nice tie-breaker ;)
