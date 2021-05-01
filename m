From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/jellyfin: enhanced test
Date: Sat, 01 May 2021 13:25:20 +0000
Message-ID: <120548.r649785814@nixpkgs.nixlore.dev>
In-Reply-To: <120548@nixpkgs.nixlore.dev>
References: <120548@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120548#pullrequestreview-649785814
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

My main concerns are the use of sleeps; on oversubscribed machines 1s may not be enough which will cause the test to fail (and it's a bit brittle anyway)
