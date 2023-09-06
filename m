From: "phw" <phw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: picard records chromaprint's store path in its INI file but doesn't update that path when chromaprint changes
Date: Wed, 06 Sep 2023 23:09:03 +0000
Message-ID: <96199.c1709240231@nixpkgs.nixlore.dev>
In-Reply-To: <96199@nixpkgs.nixlore.dev>
References: <96199@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96199#issuecomment-1709240231
X-GitHub-Login: phw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The proper solution to this is to not configure a path to a specific fpcalc path but leave that configuration empty (the default) so Picard searches the path for fpcalc.

This works since Picard 2.5.6. I think this issue can be closed.
