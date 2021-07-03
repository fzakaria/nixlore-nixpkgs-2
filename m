From: "maralorn" <maralorn@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] ghc: 8.10.4 -> 8.10.6
Date: Sat, 03 Jul 2021 11:41:23 +0000
Message-ID: <126195.c873394665@nixpkgs.nixlore.dev>
In-Reply-To: <126195@nixpkgs.nixlore.dev>
References: <126195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/126195#issuecomment-873394665
X-GitHub-Login: maralorn
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, the big hydra run is generally not a blocker. And we don‘t need to wait for the aarch64 support.

But last time we tried ghc 8.10.5 it had some problems breaking some packages and it was said that 8.10.6 will come soon within a week or so. That’s why we decided to not push this further without a good reason.

Is there a special reason why you‘d want 8.10.5 soon?
