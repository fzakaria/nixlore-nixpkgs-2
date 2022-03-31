From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Hydra's /nix/store appears to be in a bad state
Date: Thu, 31 Mar 2022 03:38:28 +0000
Message-ID: <166481.c1084039761@nixpkgs.nixlore.dev>
In-Reply-To: <166481@nixpkgs.nixlore.dev>
References: <166481@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166481#issuecomment-1084039761
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It looks like what went wrong happened on the last line of the log for [this build](https://hydra.nixos.org/build/171089106/nixlog/13/tail):

```
rmdir: failed to remove '/nix/store/x9ki9qiwz5rrvbrkcahhia5zi77mww2b-pcre-mips64el-linux-gnuabi64-8.45-bin/bin': Directory not empty
```
