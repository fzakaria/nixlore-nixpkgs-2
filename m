From: "chuangzhu" <chuangzhu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headlines: init at 0.7.2
Date: Tue, 13 Dec 2022 07:55:07 +0000
Message-ID: <197501.c1347884752@nixpkgs.nixlore.dev>
In-Reply-To: <197501@nixpkgs.nixlore.dev>
References: <197501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197501#issuecomment-1347884752
X-GitHub-Login: chuangzhu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I dug a bit into the problem and seems that it's because GStreamer cannot parse M3U files with multiple resolution options. Anyway, I don't think it is a bug of packaging. I'll mark this PR ready to merge.
