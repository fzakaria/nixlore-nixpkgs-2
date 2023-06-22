From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] stdenv: let overrideAttrs accept attrset OR function
Date: Thu, 22 Jun 2023 12:26:31 +0000
Message-ID: <239005.c1602548932@nixpkgs.nixlore.dev>
In-Reply-To: <239005@nixpkgs.nixlore.dev>
References: <239005@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239005#issuecomment-1602548932
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

re code path, that's because of `||` early cutoff

re basically identical: probably master did not change for this expression between the commits that were in quick sequence. GC stats are non-deterministic, time is noisy as commonly expected. So yes, they're as equal as you can ever expect them to be.
