From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] deepin.deepin-turbo: init 0.0.6.3
Date: Tue, 07 Feb 2023 05:00:41 +0000
Message-ID: <215054.rc1098178987@nixpkgs.nixlore.dev>
In-Reply-To: <215054.patch.70d75c24e41b@nixpkgs.nixlore.dev>
References: <215054@nixpkgs.nixlore.dev> <215054.patch.70d75c24e41b@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215054#discussion_r1098178987
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/desktops/deepin/misc/deepin-turbo/default.nix b/pkgs/desktops/deepin/misc/deepin-turbo/default.nix
> @@ -0,0 +1,45 @@
> [...]
> +  ];
> +
> +  buildInputs = [
> +    dtkwidget
> +  ];
> +
> +  postPatch = ''
> +    substituteInPlace src/booster-dtkwidget/CMakeLists.txt --replace "/usr" "$out"

substituteInPlace accepts multiple filenames as arguments.
