From: "ksilp" <ksilp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Docker image scanning issue
Date: Mon, 10 Jul 2023 16:20:55 +0000
Message-ID: <240509.c1629286832@nixpkgs.nixlore.dev>
In-Reply-To: <240509@nixpkgs.nixlore.dev>
References: <240509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/240509#issuecomment-1629286832
X-GitHub-Login: ksilp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try running a scan without using a docker file per instruction below (scroll to the bottom):
https://docs.fluidattacks.com/machine/scanner/standalone/casa/
I found that it yields the same result as using docker file but much slower.  The result .csv file would be on your local computer instead of in the container that you would have to copy over.
