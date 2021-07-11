From: "das-g" <das-g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Telegram client (tdesktop) shows most text in monospace
Date: Sun, 11 Jul 2021 09:39:01 +0000
Message-ID: <129733.c877770268@nixpkgs.nixlore.dev>
In-Reply-To: <129733@nixpkgs.nixlore.dev>
References: <129733@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129733#issuecomment-877770268
X-GitHub-Login: das-g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After hours of building I can confirm that the problem was indeed introduced by 9852c9e5b66f33c912b52bbf1e4e1369353ecc50. `tdesktop` built from 9852c9e5b66f33c912b52bbf1e4e1369353ecc50 is affected by the issue while `tdesktop` built from its only parent commit c9cc001679617321b64641cbfcf969fc749a8295 isn't affected.
