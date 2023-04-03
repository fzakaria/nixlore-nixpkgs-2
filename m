From: "quantenzitrone" <quantenzitrone@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] fishPlugins.sponge: init at 1.1.0
Date: Mon, 03 Apr 2023 18:52:04 +0000
Message-ID: <200457.c1494812807@nixpkgs.nixlore.dev>
In-Reply-To: <200457@nixpkgs.nixlore.dev>
References: <200457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200457#issuecomment-1494812807
X-GitHub-Login: quantenzitrone
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ok, i actually got it working by setting `set sponge_allow_previously_successful false`, otherwise sponge would just remove all my new history
i actually stopped using sponge after a while, because i ran into the same problem of it removing all new history and i didn't find it that useful after all, because even before it started removing all new history, it annoyed me more than feeling useful
maybe sponge is a bit buggy 😬
