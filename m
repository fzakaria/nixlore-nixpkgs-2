From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixpkgs-docs: when to prefer passthru.tests over installCheckPhase
Date: Wed, 21 Apr 2021 07:25:54 +0000
Message-ID: <119731.rc617267019@nixpkgs.nixlore.dev>
In-Reply-To: <119731.rc616938507@nixpkgs.nixlore.dev>
References: <119731@nixpkgs.nixlore.dev> <119731.rc616938507@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119731#discussion_r617267019
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/stdenv/meta.chapter.md b/doc/stdenv/meta.chapter.md
> @@ -134,7 +134,27 @@ Attribute Set `lib.platforms` defines [various common lists](https://github.com/
> [...]
> +    version-check = runCommand "key-help" {} ''
> +      ${key}/bin/KeY --help | grep -Fw ${version}
> +      touch $out
> +    '';
> +  };
> +}
> +```
> +

> but I don't see it as a blocker and realize you might not know the answer.

Correct, I don't know if we have enough experience/consensus to be able to put into words authoritative advice on this yet, so I left it out for now.
