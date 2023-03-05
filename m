From: "nullishamy" <nullishamy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] neovim, libuv: add debug output
Date: Sun, 05 Mar 2023 22:59:27 +0000
Message-ID: <219400.c1455235144@nixpkgs.nixlore.dev>
In-Reply-To: <219400@nixpkgs.nixlore.dev>
References: <219400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219400#issuecomment-1455235144
X-GitHub-Login: nullishamy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for that. Got it running, and still getting the crashes with the same function:
```
#0  0x00007f79dfeaa9ee in push_fs_result () from /nix/store/gw7w2qb2afjclxpc4hqj0hjzqv807fic-libluv-1.43.0-0/lib/libluv.so.1
```
