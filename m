From: "Zahrun" <Zahrun@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kdenlive: cannot render "selected zone"
Date: Tue, 25 Apr 2023 21:02:06 +0000
Message-ID: <223654.c1522411301@nixpkgs.nixlore.dev>
In-Reply-To: <223654@nixpkgs.nixlore.dev>
References: <223654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/223654#issuecomment-1522411301
X-GitHub-Login: Zahrun
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This one is still happening in 23.04.0 but I think it is exactly the same race condition as in https://github.com/NixOS/nixpkgs/issues/220168, https://bugs.kde.org/show_bug.cgi?id=467696, and https://bugreports.qt.io/browse/QTBUG-112258
Some people can and some people can't reproduce it. However reproducible NixOS might be, maybe this is kernel/hardware dependent or something
