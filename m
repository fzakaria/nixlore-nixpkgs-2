From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linux_zen: init at 5.7.10
Date: Mon, 03 Aug 2020 20:37:13 +0000
Message-ID: <94027.c668229484@nixpkgs.nixlore.dev>
In-Reply-To: <94027@nixpkgs.nixlore.dev>
References: <94027@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94027#issuecomment-668229484
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've tested the kernel on both Amd and Intel hardware and everything works perfectly for me.
I didn't really expect it, but most of my programs feel more responsive, especially Firefox feels noticeably snappier with this kernel.

Specific things tested:
ZFS, zram, web browsing, video playback and the rtl8821CE module; updated via overlay from: #94157
