From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Qutebrowser needs the library tldextract in order for qute-pass to work
Date: Wed, 29 Jun 2022 20:59:47 +0000
Message-ID: <179361.c1170488062@nixpkgs.nixlore.dev>
In-Reply-To: <179361@nixpkgs.nixlore.dev>
References: <179361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179361#issuecomment-1170488062
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We patch the userscripts that qutebrowser ship with:
https://github.com/NixOS/nixpkgs/blob/2be2461a98380707dcd3858f927f4fa090b84682/pkgs/applications/networking/browsers/qutebrowser/default.nix#L103-L113
If you write your own or download others you have to manually make the required dependencies available to them.
