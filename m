From: "alexeymuranov" <alexeymuranov@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: After upgrading to NixOS 20.09, some applications do not start when using linuxPackages_hardened, complaining about chrome-sandbox
Date: Thu, 10 Sep 2020 19:12:08 +0000
Message-ID: <97682.c690644848@nixpkgs.nixlore.dev>
In-Reply-To: <97682@nixpkgs.nixlore.dev>
References: <97682@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/97682#issuecomment-690644848
X-GitHub-Login: alexeymuranov
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting
```nix
{ # ...
  security.chromiumSuidSandbox.enable = true;
}
```
resolves the problem for `chromium` but not for any of the others.
