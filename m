From: "cust0dian-old" <cust0dian-old@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] navi: init at 2.7.1
Date: Tue, 04 Aug 2020 09:23:31 +0000
Message-ID: <94469.rc464919139@nixpkgs.nixlore.dev>
In-Reply-To: <94469.rc464864070@nixpkgs.nixlore.dev>
References: <94469@nixpkgs.nixlore.dev> <94469.rc464864070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94469#discussion_r464919139
X-GitHub-Login: cust0dian-old
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/misc/navi/default.nix b/pkgs/applications/misc/navi/default.nix
> @@ -0,0 +1,29 @@
> [...]
> +    sha256 = "12p9l41k7isaapr0xbsm7brkjrv7i8826y029i12psz92nsynk29";
> +  };
> +
> +  cargoSha256 = "11dc3gc7fyikbbgacmljhysr2sl7lmq6w3bsfcf2cqny39r25yp0";
> +
> +  nativeBuildInputs = [ makeWrapper ];
> +
> +  postInstall = ''

They are not really completions, they are adding key binding for navi widget, and upstream recommends [opting into it via invoking subcommand](https://github.com/denisidoro/navi#shell-widget) in your rc file — would we want to implicitly set it up for users?
