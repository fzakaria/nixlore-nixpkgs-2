From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] crystal: init at 1.0.0
Date: Tue, 30 Mar 2021 09:18:19 +0000
Message-ID: <118019.c810060702@nixpkgs.nixlore.dev>
In-Reply-To: <118019@nixpkgs.nixlore.dev>
References: <118019@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118019#issuecomment-810060702
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Generally yes, but this crystal situation is a little different.

Crystal just hit 1.0 and several of the crystal packages we have depend on various older versions. It's *much* more obvious to someone looking at this what is going on and it will only be for a while until everything works properly with 1.0 in which case any specific overrides for older/legacy packages will be done as they should in `all-packages.nix`
