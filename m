From: "jalbstmeijer" <jalbstmeijer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: exodus
Date: Sat, 19 Oct 2024 14:11:13 +0000
Message-ID: <259735.c2423906244@nixpkgs.nixlore.dev>
In-Reply-To: <259735@nixpkgs.nixlore.dev>
References: <259735@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259735#issuecomment-2423906244
X-GitHub-Login: jalbstmeijer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Think similar issue, with NixOS 24.05 stable.

I get java script back. Are they doing a browser check?

On the browser I can download.

```
error: builder for '/nix/store/l3a2xsx03y6db1b2ljibnkj7ib9ddxpp-exodus-linux-x64-24.19.4.zip.drv' failed with exit code 1;
       last 7 log lines:
       >
       > trying https://downloads.exodus.com/releases/exodus-linux-x64-24.19.4.zip
       >   % Total    % Received % Xferd  Average Speed   Time    Time     Time  Current
       >                                  Dload  Upload   Total   Spent    Left  Speed
       >   0  9434    0     0    0     0      0      0 --:--:-- --:--:-- --:--:--     0
       > curl: (56) The requested URL returned error: 403
       > error: cannot download exodus-linux-x64-24.19.4.zip from any mirror
```
