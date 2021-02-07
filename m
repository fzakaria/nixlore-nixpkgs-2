From: "ducaale" <ducaale@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ht-rust: init at 0.5.0
Date: Sun, 07 Feb 2021 14:09:19 +0000
Message-ID: <112110.c774680344@nixpkgs.nixlore.dev>
In-Reply-To: <112110@nixpkgs.nixlore.dev>
References: <112110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112110#issuecomment-774680344
X-GitHub-Login: ducaale
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@payasrelekar ht author here, Thanks for taking the time to make ht available in nixpkgs. Would you mind renaming the package to `ht-rust` so it can be consistent with the [homebrew-core](https://github.com/Homebrew/homebrew-core/blob/master/Formula/ht-rust.rb) version?

>Built OK for me on NixOS but literally the first request I made caused a panic:

This is now fixed as part of the v0.5.0 release. If for some reason you can't upgrade to that version, you can unset the `HOST` header as a workaround i.e `ht -v https://ipinfo.io/json host:`.
