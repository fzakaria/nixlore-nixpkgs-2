From: "winterqt" <winterqt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Jellyfin cannot stream data since 22.05
Date: Sun, 19 Jun 2022 20:50:53 +0000
Message-ID: <178123.c1159808674@nixpkgs.nixlore.dev>
In-Reply-To: <178123@nixpkgs.nixlore.dev>
References: <178123@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178123#issuecomment-1159808674
X-GitHub-Login: winterqt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It smells like an upstream-issue where the `--ffmpeg` flag does not re-configure the `encoding.xml` file.

I'd recommend opening an issue upstream (if you weren't going to already), so we won't have to edit it ourselves in `preStart` indefinitely.
