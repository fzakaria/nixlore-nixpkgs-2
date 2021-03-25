From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Convert remaining python2 applications over to python3
Date: Thu, 25 Mar 2021 09:23:24 +0000
Message-ID: <101964.c806495167@nixpkgs.nixlore.dev>
In-Reply-To: <101964@nixpkgs.nixlore.dev>
References: <101964@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101964#issuecomment-806495167
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Next step would be to make `python` an alias to `python2` in `aliases.nix` and evaluate Nixpkgs with `allowAliases = false;`.
