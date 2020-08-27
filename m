From: "schmittlauch" <schmittlauch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Thu, 27 Aug 2020 21:51:44 +0000
Message-ID: <96199.c682209456@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-682209456
X-GitHub-Login: schmittlauch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If considering to patch at all, maybe the patch can be designed in a way that upstream accepts it?
The question is whether upstream deliberately wanted to hardcode the fpcalc path or whether that was just the quick'n'dirty way to achieve the desired outcome.
