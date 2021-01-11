From: "markuskowa" <markuskowa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tmp: Make /tmp on ramdisk usable again
Date: Mon, 11 Jan 2021 09:04:57 +0000
Message-ID: <107497.c757761707@nixpkgs.nixlore.dev>
In-Reply-To: <107497@nixpkgs.nixlore.dev>
References: <107497@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107497#issuecomment-757761707
X-GitHub-Login: markuskowa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are there any plans to back port this fix to 20.09? I just ran into the same problem, wondering how a build can fail on a 128GB tmpfs:
```
tmpfs on /tmp type tmpfs (rw,nosuid,nodev,nr_inodes=409600)
```
from (20.09.2344.a3a3dda3bac)
