From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] simgear: 2020.3.4 -> 2020.3.6
Date: Tue, 16 Mar 2021 02:20:57 +0000
Message-ID: <115594.c799892453@nixpkgs.nixlore.dev>
In-Reply-To: <115594@nixpkgs.nixlore.dev>
References: <115594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115594#issuecomment-799892453
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

* meta.homepage is unreachable https://gitorious.org/fg/simgear
* maybe this is the homepage: https://wiki.flightgear.org/SimGear?
* it seems like this is purely a library -- actually only 2 static libraries and headers. based on the homepage it should primary be used in a program called flightgear, which we don't appear to have in nixpkgs.
* so i'm not entirely sure what the point of this is
