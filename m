From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] google-guest-oslogin: 20220721.00 -> 20230202.00
Date: Sun, 05 Feb 2023 20:19:27 +0000
Message-ID: <214697.c1418255228@nixpkgs.nixlore.dev>
In-Reply-To: <214697@nixpkgs.nixlore.dev>
References: <214697@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214697#issuecomment-1418255228
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `google-oslogin` VM test currently fails, which is fixed by https://github.com/NixOS/nixpkgs/pull/214811.

I cherry-picked both together and it succeeds with it, and as https://github.com/NixOS/nixpkgs/pull/214811 only fixes our mock server, we can merge this.
