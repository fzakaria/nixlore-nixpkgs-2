From: "Coda-Coda" <Coda-Coda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Stretchly is out of date
Date: Wed, 14 Apr 2021 04:51:09 +0000
Message-ID: <119283.c819225558@nixpkgs.nixlore.dev>
In-Reply-To: <119283@nixpkgs.nixlore.dev>
References: <119283@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/119283#issuecomment-819225558
X-GitHub-Login: Coda-Coda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@1000101 Thanks for the help so far, but actually, it still doesn't quite work as expected 🙁
The main issue is that the icon doesn't appear anymore (the Stretchly UI is missing).
This might be related to https://github.com/hovancik/stretchly/issues/849 and `libappindicator`. I am not sure.
A .electron-wrapp process does appear to stay running after running `stretchly`.

It would be nice to have this fixed please - but no pressure, it's really not critical 🙂
I've tried a bit myself, but am mostly making wild guesses, happy to learn from what you might do though.

If I run `stretchly` I now get the following:
```bash
$ stretchly 
Stretchly command instance: started

Error: command /nix/store/dgkyb9r0f4qckh2l7gfrb7hb5drrc4gb-stretchly-1.5.0/share/stretchly/app.asar is not supported
Forwarding command to main instance
16:33:13.568 › Stretchly: loading settings
16:33:13.574 › Stretchly: starting Idle time monitoring
16:33:13.575 › Stretchly: starting DND monitoring
(node:4732) electron: The default of contextIsolation is deprecated and will be changing from false to true in a future release of Electron.  See https://github.com/electron/electron/issues/23506 for more information
```
