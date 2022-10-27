From: "sbruder" <sbruder@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] invidious: unstable-2022-08-13 -> unstable-2022-11-02
Date: Thu, 27 Oct 2022 14:10:14 +0000
Message-ID: <196821.r1158353868@nixpkgs.nixlore.dev>
In-Reply-To: <196821@nixpkgs.nixlore.dev>
References: <196821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196821#pullrequestreview-1158353868
X-GitHub-Login: sbruder
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

Sorry for not replying sooner, I didn’t really have the time lately.
This looks good and works from what I tested, thanks!

One thing that is not ideal is that invidious logs many instances of `WARNING: Unsupported BIO ctrl call (73)` and `WARNING: Unsupported BIO ctrl call (76)`, which probably is a bug in crystal fixed by https://github.com/crystal-lang/crystal/pull/12034, so it should get fixed by https://github.com/NixOS/nixpkgs/pull/195606.

Reviewed-by: sbruder <sbruder@users.noreply.github.com>
