From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rust-hypervisor-firmware: fix build
Date: Tue, 26 Sep 2023 00:32:23 +0000
Message-ID: <257345.c1734647217@nixpkgs.nixlore.dev>
In-Reply-To: <257345@nixpkgs.nixlore.dev>
References: <257345@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257345#issuecomment-1734647217
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

What broke this was not the rust 1.72.0 bump, but #176694.
Some time I can go back to the drawing board and improve it, but for now this workaround is acceptable.
