From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] docs/go: Document respected attributes better
Date: Tue, 15 Sep 2020 08:42:55 +0000
Message-ID: <97856.rc488492543@nixpkgs.nixlore.dev>
In-Reply-To: <97856.rc488446280@nixpkgs.nixlore.dev>
References: <97856@nixpkgs.nixlore.dev> <97856.rc488446280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97856#discussion_r488492543
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/doc/languages-frameworks/go.xml b/doc/languages-frameworks/go.xml
> @@ -221,4 +179,73 @@ done
> [...]
> +      <title>buildFlagsArray snippet</title>
> +<programlisting>
> +      buildFlagsArray = ''
> +        -ldflags=
> +        -X main.Version=${version}
> +        -X main.Commit=${version}
> +      '';
> +    </programlisting>

Fixed.
