From: "nikitawootten" <nikitawootten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: scrcpy nix pkg on darwin crops the viewport, making scrcpy unusable
Date: Mon, 02 Feb 2026 22:09:54 +0000
Message-ID: <230378.c3837593397@nixpkgs.nixlore.dev>
In-Reply-To: <230378@nixpkgs.nixlore.dev>
References: <230378@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/230378#issuecomment-3837593397
X-GitHub-Login: nikitawootten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I was able to work around this problem by specifying metal as the render driver:
```
$ scrcpy --render-driver=metal
```
