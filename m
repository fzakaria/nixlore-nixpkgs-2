From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] install-grub.pl: Do stat() last to not hang on hanging network FS
Date: Thu, 18 Jan 2024 21:22:07 +0000
Message-ID: <253488.c1899223227@nixpkgs.nixlore.dev>
In-Reply-To: <253488@nixpkgs.nixlore.dev>
References: <253488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/253488#issuecomment-1899223227
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you add a test? NixOS tests are well suited, as you can kill, say, an NFS host.
