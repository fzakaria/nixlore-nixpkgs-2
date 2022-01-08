From: "chkno" <chkno@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] kodi: Fix Blu-ray ISO playback
Date: Sat, 08 Jan 2022 09:09:55 +0000
Message-ID: <122597.c1007920221@nixpkgs.nixlore.dev>
In-Reply-To: <122597@nixpkgs.nixlore.dev>
References: <122597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122597#issuecomment-1007920221
X-GitHub-Login: chkno
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Let's package `libudfread` separately (so other packages can use it and so it's visible to tools like `vulnix`): #153971
