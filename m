From: "eljamm" <eljamm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: qt6ct and qt6Packages.qtstyleplugins-kvantum are not working together
Date: Thu, 24 Oct 2024 13:46:53 +0000
Message-ID: <239909.c2435346736@nixpkgs.nixlore.dev>
In-Reply-To: <239909@nixpkgs.nixlore.dev>
References: <239909@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/239909#issuecomment-2435346736
X-GitHub-Login: eljamm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This happened to me lately as well. Bisecting nixpkgs, I traced the issue back to [qt6: 6.7.3 -> 6.8.0 · NixOS/nixpkgs@d4f7b84](https://github.com/NixOS/nixpkgs/commit/d4f7b842c6eb8a34930566274249602964a301fc)
