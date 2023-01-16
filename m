From: "devusb" <devusb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] kitty: unbreak on `x86_64-darwin` and fix build failure on all systems due to Bash update in `nixpkgs`
Date: Mon, 16 Jan 2023 23:35:51 +0000
Message-ID: <211135.c1384672690@nixpkgs.nixlore.dev>
In-Reply-To: <211135@nixpkgs.nixlore.dev>
References: <211135@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/211135#issuecomment-1384672690
X-GitHub-Login: devusb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@malob think it's this issue -- looks like bash in master just got bumped to 5.2 https://github.com/kovidgoyal/kitty/issues/5629
