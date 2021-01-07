From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux: build with multipath tcp support
Date: Thu, 07 Jan 2021 13:06:08 +0000
Message-ID: <108627.c756104930@nixpkgs.nixlore.dev>
In-Reply-To: <108627@nixpkgs.nixlore.dev>
References: <108627@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108627#issuecomment-756104930
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

MPTCP is an extension of TCP, it does add some new code even when disabled at runtime. I would be very happy to enable it as I've worked quite a bit on MPTCP (and still am) but I prefer to warn of the risk first.
