From: "nasadorian" <nasadorian@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] slackcat: init at 1.6
Date: Sun, 29 Nov 2020 00:51:22 +0000
Message-ID: <96222.rc532125152@nixpkgs.nixlore.dev>
In-Reply-To: <96222.rc531804690@nixpkgs.nixlore.dev>
References: <96222@nixpkgs.nixlore.dev> <96222.rc531804690@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96222#discussion_r532125152
X-GitHub-Login: nasadorian
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/networking/slackcat/default.nix b/pkgs/tools/networking/slackcat/default.nix
> @@ -0,0 +1,20 @@
> [...]
> +  };
> +  goDeps = ./deps.nix;
> +  meta = with stdenv.lib; {
> +    description = "CLI utility to post files and command output to slack";
> +    homepage = "http://slackcat.chat/";
> +    license = licenses.mit;
> +    maintainers = with maintainers; [ nasadorian ];
> +  };

Thanks @SuperSandro2000 committed
