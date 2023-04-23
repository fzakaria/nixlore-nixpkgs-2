From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: apitrace doesn't work
Date: Sun, 23 Apr 2023 17:24:37 +0000
Message-ID: <227727.c1519115523@nixpkgs.nixlore.dev>
In-Reply-To: <227727@nixpkgs.nixlore.dev>
References: <227727@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227727#issuecomment-1519115523
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Even trying the commands like `apitrace trace --api gl /home/l911p/.nix-profile/bin/google-chrome-stable --ignore-gpu-blacklist --single-process` that are on the
[apitrace wiki for google chrome](https://github.com/apitrace/apitrace/wiki/Google-Chrome-Browser) don't work, as the browser crashes, and [here](https://gitlab.freedesktop.org/mesa/mesa/-/issues/8853) i was told that it does work with just apitrace trace <binary>
