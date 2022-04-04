From: "pennae" <pennae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] stdenv: print the time the phase took if it was longer than 30s
Date: Mon, 04 Apr 2022 23:22:31 +0000
Message-ID: <166827.r931055133@nixpkgs.nixlore.dev>
In-Reply-To: <166827@nixpkgs.nixlore.dev>
References: <166827@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166827#pullrequestreview-931055133
X-GitHub-Login: pennae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

LGTM. using `date +%s` opens up possible errors in time reporting if the system clock changes, but that's not something we can easily work around (nor would it matter too much in practice)

Reviewed-by: pennae <pennae@users.noreply.github.com>
