From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osu-lazer-bin: init at 2022.1228.0
Date: Fri, 07 Apr 2023 10:21:59 +0000
Message-ID: <208236.c1500154689@nixpkgs.nixlore.dev>
In-Reply-To: <208236@nixpkgs.nixlore.dev>
References: <208236@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208236#issuecomment-1500154689
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> This has already been merged, but was wondering, how reproducible is the original `osu-lazer` derivation? Is it possible to ask ppy to also allow the hash of the original derivation to upload scores? That way we could get score uploading even with the one from source. @delan

We used to do this in the past, but upstream prefers us to ship the AppImage instead of messing with the sources: https://github.com/NixOS/nixpkgs/issues/132610.
