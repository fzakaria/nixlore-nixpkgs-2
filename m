From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 000/100] staging-next 2023-07-28
Date: Tue, 01 Aug 2023 14:33:19 +0000
Message-ID: <245935.c1660453197@nixpkgs.nixlore.dev>
In-Reply-To: <245935@nixpkgs.nixlore.dev>
References: <245935@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245935#issuecomment-1660453197
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There is a problem with the hash of `confy` - that's the only merge conflict that should be resolved in `master`, see https://github.com/NixOS/nixpkgs/pull/246048 . It could be that upstream's archives creator is not deterministic.
