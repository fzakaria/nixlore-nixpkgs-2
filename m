From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Waybar fonts broken by #97146
Date: Wed, 09 Sep 2020 19:13:28 +0000
Message-ID: <97585.c689761326@nixpkgs.nixlore.dev>
In-Reply-To: <97585@nixpkgs.nixlore.dev>
References: <97585@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97585#issuecomment-689761326
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

AFAICT your system is on 20.03, and you want to run waybar from unstable? I am afraid this bug might be related to the breaking fontconfig changes in master.

Can you try the workaround from https://github.com/NixOS/nixpkgs/issues/94073#issuecomment-668775738?
`nix run -f https://github.com/NixOS/nixpkgs/archive/5717d9d2f7ca0662291910c52f1d7b95b568fec2.tar.gz fontconfig -c fc-cache -f`

#94073 cc @jtojnar
