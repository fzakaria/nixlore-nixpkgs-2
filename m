From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Fri, 08 Oct 2021 17:20:35 +0000
Message-ID: <112046.c938906371@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-938906371
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have been also trying to do it with the tar and the deb files. The tar requires an extra install step (be it for system or user), and I get the following error:
```
pkg/prelude/bootstrap.js:1
leEnd(buf) {
           ^

SyntaxError: Unexpected token '{'
    at new Script (vm.js:89:7)
    at readPrelude (internal/bootstrap/pkg.js:29:13)
    at internal/bootstrap/pkg.js:36:18
    at internal/bootstrap/pkg.js:43:4
    at internal/bootstrap/pkg.js:44:2
```

For the deb, that does not require the extra steps, I can install it fine, but Firefox is not recognizing it.
![image](https://user-images.githubusercontent.com/8378365/136597461-6867f84b-5126-4b8a-bbe6-22f56c68feec.png)
