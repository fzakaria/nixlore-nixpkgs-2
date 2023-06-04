From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sway does not start with Vulkan renderer on AMD GPU
Date: Sun, 04 Jun 2023 14:17:10 +0000
Message-ID: <229108.c1575586536@nixpkgs.nixlore.dev>
In-Reply-To: <229108@nixpkgs.nixlore.dev>
References: <229108@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/229108#issuecomment-1575586536
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @azuwis
Now there's a different error:
```shell
$ sway
2023-06-04 16:12:35 - [main.c:582] wl_display_roundtrip failed
Segmentation fault (core dumped)
```
Here's the full log from: [$ sway -d |& tee log.txt](https://github.com/NixOS/nixpkgs/files/11645851/log.txt)
