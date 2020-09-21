From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] popeye: init at 0.8.10
Date: Mon, 21 Sep 2020 16:31:33 +0000
Message-ID: <98370.rc492194763@nixpkgs.nixlore.dev>
In-Reply-To: <98370.rc492065641@nixpkgs.nixlore.dev>
References: <98370@nixpkgs.nixlore.dev> <98370.rc492065641@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98370#discussion_r492194763
X-GitHub-Login: bryanasdev000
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

> Maybe for the future it can be done by some script.
> Again I am not an expert on it, but all the information used by those flags can be fetched by reading the git repo metadata. Maybe opening a thread on Discourse would be useful on this.
> 
> Anyway, LGTM and LGTBorg.

Good, thats what I want to to do next. Thanks for the feedback.
