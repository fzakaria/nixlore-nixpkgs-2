From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] haskellPackages.hoogleLocal: build database locally
Date: Tue, 22 Mar 2022 22:02:56 +0000
Message-ID: <165337.c1075686340@nixpkgs.nixlore.dev>
In-Reply-To: <165337@nixpkgs.nixlore.dev>
References: <165337@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165337#issuecomment-1075686340
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Also in this specific case, because there is no db generation caching, every combination of packages requires a new hoogle database to be generated, which means no substituter will have your exact configuration, which means asking the substituter is a waste of time usually.
