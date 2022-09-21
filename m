From: "sveitser" <sveitser@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] jetbrains.clion: include lldb libs instead of just the executable
Date: Wed, 21 Sep 2022 13:50:30 +0000
Message-ID: <192144.c1253742077@nixpkgs.nixlore.dev>
In-Reply-To: <192144@nixpkgs.nixlore.dev>
References: <192144@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192144#issuecomment-1253742077
X-GitHub-Login: sveitser
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks! The error message is different now but it looks like another binary called `LLDBFrontend` is needed.
```
LLDBFrontend not found: /nix/store/xbyn316f3kxqwm2r0qi8rqzcfnxbf8kr-clion-2022.2.1/clion/bin/lldb/linux/bin/LLDBFrontend
```
