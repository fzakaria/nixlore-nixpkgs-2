From: "arjan-s" <arjan-s@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: Qtile
Date: Sat, 18 Mar 2023 08:29:29 +0000
Message-ID: <221761.c1474771790@nixpkgs.nixlore.dev>
In-Reply-To: <221761@nixpkgs.nixlore.dev>
References: <221761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221761#issuecomment-1474771790
X-GitHub-Login: arjan-s
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, if qtile is the only package  depending on pywlroots, why not downgrade pywlroots to 0.15 and pin it to wlroots_0_15? Later on when the new qtile is released that supports 0.16, upgrade them in tandem?
