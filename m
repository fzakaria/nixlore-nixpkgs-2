From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rapid-photo-downloader
Date: Mon, 20 Mar 2023 16:14:56 +0000
Message-ID: <221706.c1476535588@nixpkgs.nixlore.dev>
In-Reply-To: <221706@nixpkgs.nixlore.dev>
References: <221706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221706#issuecomment-1476535588
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The fix is now on `nixpkgs-unstable` and `nixos-unstable`, so if you are on either, I guess you just need to update the channel. Otherwise, the following command should work:

```
$ nix run github:NixOS/nixpkgs/nixos-unstable#rapid-photo-downloader
```
