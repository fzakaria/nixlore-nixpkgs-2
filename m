From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] celeste: init at 0.4.6
Date: Sat, 11 Feb 2023 12:50:43 +0000
Message-ID: <215626.c1426759505@nixpkgs.nixlore.dev>
In-Reply-To: <215626@nixpkgs.nixlore.dev>
References: <215626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215626#issuecomment-1426759505
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Try wrapping it with `LD_LIBRARY_PATH` and `lib.makeLibraryPath`?
