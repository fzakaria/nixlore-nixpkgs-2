From: "veprbl" <veprbl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mesa updates trigger too many Darwin rebuilds
Date: Fri, 31 Dec 2021 21:59:27 +0000
Message-ID: <152910.c1003456759@nixpkgs.nixlore.dev>
In-Reply-To: <152910@nixpkgs.nixlore.dev>
References: <152910@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/152910#issuecomment-1003456759
X-GitHub-Login: veprbl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> **Edit:** Oh, and if something just needs the headers it shouldn't depend on Mesa, see: #118479 and #44831.

Not the case on darwin:
https://github.com/NixOS/nixpkgs/blob/eb9d896be031f146fc200e3e947f78f0234943ac/pkgs/development/libraries/mesa/stubs.nix#L10-L17
