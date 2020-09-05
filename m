From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] qt5: 5.14.2 -> 5.15.0
Date: Sat, 05 Sep 2020 01:30:39 +0000
Message-ID: <96619.c687510777@nixpkgs.nixlore.dev>
In-Reply-To: <96619@nixpkgs.nixlore.dev>
References: <96619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/96619#issuecomment-687510777
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> So we have to use a version of qt in stable for plasma that won't be supported (at some tiny point before 21.03)?

@worldofpeace We actually need to revert to Qt 5.12 in stable. Plasma 5.18 doesn't support Qt 5.14, and Plasma 5.19 is only supported until October (and isn't merged anyway).
