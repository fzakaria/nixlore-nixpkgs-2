From: "gebner" <gebner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] texlive: 2019 -> 2020
Date: Tue, 13 Oct 2020 10:15:08 +0000
Message-ID: <100121.c707640929@nixpkgs.nixlore.dev>
In-Reply-To: <100121@nixpkgs.nixlore.dev>
References: <100121@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100121#issuecomment-707640929
X-GitHub-Login: gebner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into one regression, the new biber 2.15 doesn't like authors such as `Jean{-}Marc`.  This is already fixed upstream (but not released yet): https://github.com/plk/biber/issues/329
