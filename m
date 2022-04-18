From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Prometheus: Federation scrape configuration leads to invalid param lookup
Date: Mon, 18 Apr 2022 16:11:45 +0000
Message-ID: <168960.c1101531697@nixpkgs.nixlore.dev>
In-Reply-To: <168960@nixpkgs.nixlore.dev>
References: <168960@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/168960#issuecomment-1101531697
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The issue do occur due echoing the content that way  `echo '${builtins.toJSON x}'`.
This removed the qoutes. There is a nice tool in `pkgs.formats.json` which handles that situation, but should basically do the same as it was done before.
