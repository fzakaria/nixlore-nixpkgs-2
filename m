From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: pass EFI variable flags during update too
Date: Mon, 16 Jan 2023 23:48:47 +0000
Message-ID: <211151.c1384677400@nixpkgs.nixlore.dev>
In-Reply-To: <211151@nixpkgs.nixlore.dev>
References: <211151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211151#issuecomment-1384677400
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't see how the test failure could be related to my change?

Yeah, I don't either, since the update test's configuration just passes the same flags to `bootctl update` as it always would...
