From: "minijackson" <minijackson@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ossia-score: init at 3.1.11
Date: Mon, 23 Oct 2023 18:53:40 +0000
Message-ID: <174802.rc1369136399@nixpkgs.nixlore.dev>
In-Reply-To: <174802.rc982209610@nixpkgs.nixlore.dev>
References: <174802@nixpkgs.nixlore.dev> <174802.rc982209610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174802#discussion_r1369136399
X-GitHub-Login: minijackson
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/applications/audio/ossia-score/default.nix b/pkgs/applications/audio/ossia-score/default.nix
> @@ -0,0 +1,113 @@
> [...]
> +, qtdeclarative
> +, qtquickcontrols2
> +, qtserialport
> +# TODO: not part of Qt5?
> +# , qtshadertools
> +, qtsvg
> +, qtwebsockets
> +, suil

I'm not seeing the `suil-qt5` package anymore. Was it removed?
