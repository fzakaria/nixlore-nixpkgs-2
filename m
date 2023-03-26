From: "orivej" <orivej@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] libxcrypt: Build only with strong hashes
Date: Sun, 26 Mar 2023 09:05:19 +0000
Message-ID: <220557.c1484037915@nixpkgs.nixlore.dev>
In-Reply-To: <220557@nixpkgs.nixlore.dev>
References: <220557@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220557#issuecomment-1484037915
X-GitHub-Login: orivej
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I see that `mailutils` uses weak auth during tests to interact with its mock server, i.e. it sends plaintext `USER name`, `PASS  guessme` before sending other testing queries. Maybe we should ask its developers on the best way forward (https://savannah.gnu.org/support/?group=mailutils) and meanwhile use `libxcrypt-legacy` or disable tests.
