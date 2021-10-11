From: "c00w" <c00w@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: bbr cannot be used on default kernel for `aarch64`, `CONFIG_TCP_CONG_BBR` is not set
Date: Mon, 11 Oct 2021 03:18:32 +0000
Message-ID: <141051.c939646150@nixpkgs.nixlore.dev>
In-Reply-To: <141051@nixpkgs.nixlore.dev>
References: <141051@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/141051#issuecomment-939646150
X-GitHub-Login: c00w
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hah - I am definitely interested in this - AFAICT this keeps alternating - i.e. I've seen that sometimes the kernel enables it and sometimes it doesn't - I think the critical bit is actually to add a test to nixpkgs to ensure this is enabled, then fix the kernel config.
