From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: zoom-us fails to start
Date: Sat, 08 Aug 2020 19:31:00 +0000
Message-ID: <94958.c670965386@nixpkgs.nixlore.dev>
In-Reply-To: <94958@nixpkgs.nixlore.dev>
References: <94958@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94958#issuecomment-670965386
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Update: after a quick `nix-channel --update` and `home-manager switch`, and now when I launch zoom simply nothing happens:
```
~/dev 
❯ zoom-us

~/dev 
❯ echo $?   
0

~/dev 
❯ 
```
But there's no window that opens, no new app in the tray, nothing as far as I can tell... Same story with the `zoom` executable.
