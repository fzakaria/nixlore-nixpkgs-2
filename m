From: "prusnak" <prusnak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.libusb1: 1.9 -> 1.9.1
Date: Mon, 04 Jan 2021 09:10:24 +0000
Message-ID: <108292.c753854777@nixpkgs.nixlore.dev>
In-Reply-To: <108292@nixpkgs.nixlore.dev>
References: <108292@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108292#issuecomment-753854777
X-GitHub-Login: prusnak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> * If the Packages does not contain any tests add 'doCheck = false;'`and a`pythonImportsCheck`.

@SuperSandro2000 Seems there is a typo how you quote `doCheck = false;` your script. Fix:

``` patch
-* If the Packages does not contain any tests add 'doCheck = false;'`and a`pythonImportsCheck`.
+* If the Packages does not contain any tests add `doCheck = false;`and a`pythonImportsCheck`.
```
