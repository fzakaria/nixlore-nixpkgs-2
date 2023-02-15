From: "tejing1" <tejing1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] puddletag: fix wrapping
Date: Wed, 15 Feb 2023 12:50:24 +0000
Message-ID: <213707.c1431318777@nixpkgs.nixlore.dev>
In-Reply-To: <213707@nixpkgs.nixlore.dev>
References: <213707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213707#issuecomment-1431318777
X-GitHub-Login: tejing1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like `chromaprint` has a broken dependency, `m2r`. I presume that's why the `puddletag` expression explicitly removes the dependency. Fixing `m2r` is definitely outside the scope of this pr, though.
