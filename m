From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] cwltool: init at 3.1.20210628163208
Date: Thu, 22 Jul 2021 02:13:42 +0000
Message-ID: <130903.rc674456272@nixpkgs.nixlore.dev>
In-Reply-To: <130903.rc674411395@nixpkgs.nixlore.dev>
References: <130903@nixpkgs.nixlore.dev> <130903.rc674411395@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130903#discussion_r674456272
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/science/misc/cwltool/default.nix b/pkgs/applications/science/misc/cwltool/default.nix
> @@ -0,0 +1,40 @@
> [...]
> +    psutil
> +    pydot
> +    schema-salad
> +    shellescape
> +    typing-extensions
> +  ];
> +
> +  doCheck = false; # hard to setup

I don't have an explanation, but feel free to add your own
