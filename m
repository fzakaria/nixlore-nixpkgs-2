From: "AndersonTorres" <AndersonTorres@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] cmake: 3.22.3 -> 3.23.2
Date: Wed, 22 Jun 2022 02:38:36 +0000
Message-ID: <178206.c1162564793@nixpkgs.nixlore.dev>
In-Reply-To: <178206@nixpkgs.nixlore.dev>
References: <178206@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178206#issuecomment-1162564793
X-GitHub-Login: AndersonTorres
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Doensn't that increase the risk of problems like #171380? Or perhaps it's equally bad, so using one or the other doesn't change the risk of library clashes?

Honestly I don't know. 
I believe that it would make no difference here, because QT is employed uniquely to provide a fancy graphical UI. Indeed, only qtbase and the qt wrapper are used. The probability of a clash is very small.

Also, as I said, cmake is neither a QT package nor rely on it to its main function (aka generate build files).
