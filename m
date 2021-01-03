From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/11] [20.09] chromium: Backport various patches from nixos-unstable
Date: Sun, 03 Jan 2021 17:30:33 +0000
Message-ID: <108231.c753650090@nixpkgs.nixlore.dev>
In-Reply-To: <108231@nixpkgs.nixlore.dev>
References: <108231@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108231#issuecomment-753650090
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Could be due to /tmp being too small or running out of inodes.

Makes sense, I use `tmpOnTmpfs = true;`.
