From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Fix / update pulseview and libsigrok
Date: Tue, 03 May 2022 12:59:23 +0000
Message-ID: <171380.r960333077@nixpkgs.nixlore.dev>
In-Reply-To: <171380@nixpkgs.nixlore.dev>
References: <171380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171380#pullrequestreview-960333077
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I suggest moving the stdenv to passthru, that should also eliminate the big rebuild amount.
