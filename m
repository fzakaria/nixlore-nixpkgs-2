From: "trofi" <trofi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: texlive.combine results in non-reproducible derivation
Date: Tue, 05 Oct 2021 23:01:30 +0000
Message-ID: <102917.c934996873@nixpkgs.nixlore.dev>
In-Reply-To: <102917@nixpkgs.nixlore.dev>
References: <102917@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102917#issuecomment-934996873
X-GitHub-Login: trofi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Noticed it as well. `.fmt` files seem to contain textual build date (in .gzip in UTF-16)
