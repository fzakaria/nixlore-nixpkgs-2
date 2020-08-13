From: "symphorien" <symphorien@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] blueberry: init at 1.3.9
Date: Thu, 13 Aug 2020 14:07:24 +0000
Message-ID: <94819.c673500306@nixpkgs.nixlore.dev>
In-Reply-To: <94819@nixpkgs.nixlore.dev>
References: <94819@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94819#issuecomment-673500306
X-GitHub-Login: symphorien
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
(blueberry.py:16628): com.linuxmint.blueberry-WARNING **: 16:05:45.885: Could not retrieve the BT adapter name with 'bt-adapter -i': Command '['timeout', '2s', 'bt-adapter', '-i']' returned non-zero exit status 127.
```
it looks like it depends on bt-adapter, which is not installed on my system
