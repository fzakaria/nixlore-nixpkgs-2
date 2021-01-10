From: "ajs124" <ajs124@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/boot: Specify the type for tmpfs mounts
Date: Sun, 10 Jan 2021 00:46:59 +0000
Message-ID: <108860.c757391625@nixpkgs.nixlore.dev>
In-Reply-To: <108860@nixpkgs.nixlore.dev>
References: <108860@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108860#issuecomment-757391625
X-GitHub-Login: ajs124
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

systemd doesn't merge these options, but overwrites. So even with #108881, you'd have no inode limit.
