From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive: how to get texdoc to work?
Date: Thu, 22 Apr 2021 13:23:44 +0000
Message-ID: <118757.c824838210@nixpkgs.nixlore.dev>
In-Reply-To: <118757@nixpkgs.nixlore.dev>
References: <118757@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/118757#issuecomment-824838210
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A proper solution for collisions is to make sure that there isn't a duplicate man page in texlive.bin.core{,-big}.

Shipping tlpdb should not be a problem, the question is how to make it so that texdoc finds it.
