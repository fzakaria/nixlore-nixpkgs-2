From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popeye: init at 0.8.10
Date: Mon, 21 Sep 2020 16:03:14 +0000
Message-ID: <98370.rc492176430@nixpkgs.nixlore.dev>
In-Reply-To: <98370.rc492065641@nixpkgs.nixlore.dev>
References: <98370@nixpkgs.nixlore.dev> <98370.rc492065641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98370#discussion_r492176430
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

A small hint: if you need to use another file as an example, copy its link here. You can even click at "view file" and copy the URL of the specific line.

https://github.com/NixOS/nixpkgs/blob/142f6d8515b699e08052482a69fc4c9a0f4fd041/pkgs/applications/networking/cluster/velero/default.nix#L19
