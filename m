From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: psst: displays a blank screen on KDE Wayland
Date: Wed, 15 Mar 2023 02:44:01 +0000
Message-ID: <220297.c1469220210@nixpkgs.nixlore.dev>
In-Reply-To: <220297@nixpkgs.nixlore.dev>
References: <220297@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/220297#issuecomment-1469220210
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I’m guessing an impurity in this case. psst depends on *something* at runtime which it doesn’t declare but which happens to be present on my machine (and on others not seeing this problem).

When you’ve tried on both gnome and kde on NixOS, have you built different configurations using specializations or in different generations or are you just logging out of one environment and into the other?
