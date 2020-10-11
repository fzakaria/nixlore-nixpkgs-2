From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Impossible (?) to customise DBus system config
Date: Sun, 11 Oct 2020 04:15:06 +0000
Message-ID: <100205.c706647273@nixpkgs.nixlore.dev>
In-Reply-To: <100205@nixpkgs.nixlore.dev>
References: <100205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100205#issuecomment-706647273
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, it does `<xsl:copy-of select="child::node()[name() != 'include'`. We just need to add a `and name != 'ignore-missing` and it should work.
