From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popeye: init at 0.8.10
Date: Mon, 21 Sep 2020 13:57:14 +0000
Message-ID: <98370.rc492065641@nixpkgs.nixlore.dev>
In-Reply-To: <98370.patch.8465b4849bf4@nixpkgs.nixlore.dev>
References: <98370@nixpkgs.nixlore.dev> <98370.patch.8465b4849bf4@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98370#discussion_r492065641
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/networking/cluster/popeye/default.nix b/pkgs/applications/networking/cluster/popeye/default.nix
> @@ -0,0 +1,34 @@
> [...]
> +  };
> +
> +  buildFlagsArray = ''
> +    -ldflags=
> +      -s -w
> +      -X github.com/derailed/popeye/cmd.version=${version}
> +      -X github.com/derailed/popeye/cmd.commit=b7a876eafd4f7ec5683808d8d6880c41c805056a
> +      -X github.com/derailed/popeye/cmd.date=2020-08-25T23:02:30Z

I'm not an expert on Go packaging here, and maybe my question can be a bit amiss, but, is this info needed somehow?

What is the meaning of these `-X` flags?
