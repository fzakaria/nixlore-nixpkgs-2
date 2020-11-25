From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: Alleviate race in scripted test
Date: Wed, 25 Nov 2020 19:41:44 +0000
Message-ID: <104923.c733912610@nixpkgs.nixlore.dev>
In-Reply-To: <104923@nixpkgs.nixlore.dev>
References: <104923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104923#issuecomment-733912610
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This seems reasonable: setting the MTU on these interfaces is, iirc, controlled by the .link files and based off a udev trigger. I don't know if there's a better way to make sure that's happened.
