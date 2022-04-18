From: "sorki" <sorki@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: unable to build devicetree overlays
Date: Mon, 18 Apr 2022 09:51:50 +0000
Message-ID: <169070.c1101274471@nixpkgs.nixlore.dev>
In-Reply-To: <169070@nixpkgs.nixlore.dev>
References: <169070@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169070#issuecomment-1101274471
X-GitHub-Login: sorki
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, this is a regression as some device tree files are missing `compatible` stanza.  Fixed in #166114
