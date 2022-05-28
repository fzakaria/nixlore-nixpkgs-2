From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Sat, 28 May 2022 15:40:20 +0000
Message-ID: <171380.c1140285556@nixpkgs.nixlore.dev>
In-Reply-To: <171380@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#issuecomment-1140285556
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@bendlas: Now that https://github.com/NixOS/nixpkgs/pull/174738 has been merged, would you like to split this PR up so that we can apply the package update (quickly) and later fix the stdenv issue properly? (I like the suggestion by @sternenseemann, to provide the correct boost in the libsForQt* scope.)

Let me know if you don't have time, and I can make a PR for the package update.
