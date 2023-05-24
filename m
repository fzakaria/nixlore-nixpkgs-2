From: "bjornfor" <bjornfor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] avrdude: always build documentation on Linux
Date: Wed, 24 May 2023 17:16:18 +0000
Message-ID: <233836.r1442406247@nixpkgs.nixlore.dev>
In-Reply-To: <233836@nixpkgs.nixlore.dev>
References: <233836@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/233836#pullrequestreview-1442406247
X-GitHub-Login: bjornfor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

I feel the title `avrdude: repair documentation` is dishonest. Looks like it should be `avrdude: always build documentation`? And since docSupport was disabled by default due to being "a big dependency" (as commented in the Nix file), I think it requires some justification to change the default.
