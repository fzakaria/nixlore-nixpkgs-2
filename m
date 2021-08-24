From: "sternenseemann" <sternenseemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: introduce withCFlags
Date: Tue, 24 Aug 2021 22:36:38 +0000
Message-ID: <135533.c905022111@nixpkgs.nixlore.dev>
In-Reply-To: <135533@nixpkgs.nixlore.dev>
References: <135533@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135533#issuecomment-905022111
X-GitHub-Login: sternenseemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Don't feel like `stdenvAdapters` is the right place for this since this doesn't change a `stdenv`, but overrides `stdenv` for a package (which is then returned).
