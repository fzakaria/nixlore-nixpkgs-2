From: "adisbladis" <adisbladis@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python2Packages.certifi: init at 2019.11.28
Date: Fri, 02 Jul 2021 08:32:44 +0000
Message-ID: <127453.c872822340@nixpkgs.nixlore.dev>
In-Reply-To: <127453@nixpkgs.nixlore.dev>
References: <127453@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127453#issuecomment-872822340
X-GitHub-Login: adisbladis
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dotlambda I took the liberty of reworking this PR a bit.
We now use `2019.11.28` for building the package but inherit the cert bundle from the maintained python3-only version.

I think this is a decent solution with minimal maintenance.
