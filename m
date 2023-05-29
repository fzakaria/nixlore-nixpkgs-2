From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: gst-plugins-rs
Date: Mon, 29 May 2023 10:02:39 +0000
Message-ID: <234723.c1566886292@nixpkgs.nixlore.dev>
In-Reply-To: <234723@nixpkgs.nixlore.dev>
References: <234723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/234723#issuecomment-1566886292
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oof the tests timed out on aarch64 on one and livesync plugin test failed on the other. I guess I'll make that timeout longer and disabled livesync on aarch64. PR incoming in the next hour or so

> This was reported to occur on Darwin in https://github.com/NixOS/nixpkgs/pull/225143, but also occurs on Linux as well.

Darwin timed out in ofborg on the PR for other reasons (ofborg's internal timeout, not the timeout I set on the tests). It successfully built on Hydra after merging and I had tested it locally
