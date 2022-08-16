From: "booklearner" <booklearner@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] spin-framework: init at `0.4.0`
Date: Tue, 16 Aug 2022 02:01:52 +0000
Message-ID: <173444.c1216058888@nixpkgs.nixlore.dev>
In-Reply-To: <173444@nixpkgs.nixlore.dev>
References: <173444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173444#issuecomment-1216058888
X-GitHub-Login: booklearner
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like the `build.rs` script wants `rustup` at build time, but I'm not sure how to do that. I tried exporting path in `preBuild` but that didn't work. I'll dig into docs later to see how I can do this.
