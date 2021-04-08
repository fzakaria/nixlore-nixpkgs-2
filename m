From: "wahjava" <wahjava@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sway: 1.5.1 -> 1.6.0
Date: Thu, 08 Apr 2021 07:05:11 +0000
Message-ID: <118780.c815507683@nixpkgs.nixlore.dev>
In-Reply-To: <118780@nixpkgs.nixlore.dev>
References: <118780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118780#issuecomment-815507683
X-GitHub-Login: wahjava
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> When building, it didn't complain about me needing to change the sha256, so I'm not sure how to get the right value?

You need to set `sha256` to `lib.fakeSha256`, then it will try to fetch again, and display the checksum mismatch error along with right checksum which you can then replace.
