From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qt5.qtwebengine: fix Qt version number in cmake
Date: Tue, 30 Mar 2021 17:09:22 +0000
Message-ID: <118084.c810430490@nixpkgs.nixlore.dev>
In-Reply-To: <118084@nixpkgs.nixlore.dev>
References: <118084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118084#issuecomment-810430490
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> We should somehow pass the version to the module's expression.

I may have found a workaround: this picks up the version from
the sources in 5.15/default.nix and shouldn't break older Qt releases.
