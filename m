From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: i686-linux bash segfaults in QEMU VM on x86_64 host
Date: Sun, 03 Oct 2021 13:09:35 +0000
Message-ID: <133608.c932948209@nixpkgs.nixlore.dev>
In-Reply-To: <133608@nixpkgs.nixlore.dev>
References: <133608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/133608#issuecomment-932948209
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed! Downgrading the host's kernel to 5.10.70 (previously 5.14.x) helped. So one factor is the host kernel version.
