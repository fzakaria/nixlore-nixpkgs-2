From: "turboMaCk" <turboMaCk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] cachix: Fix building on hydra and reenable
Date: Sat, 21 Nov 2020 18:13:15 +0000
Message-ID: <104503.c731615462@nixpkgs.nixlore.dev>
In-Reply-To: <104503@nixpkgs.nixlore.dev>
References: <104503@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104503#issuecomment-731615462
X-GitHub-Login: turboMaCk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To clarify yesterday (during the stream) I just tried to pull `haskell-updates` branch locally and run `nix-build`. I no longer had the result though because I garbage collected it :/

Anyway I tried to pull this PR and test the build. It also no longer works for me. There is a failure in configure phase for `repline-0.4.0.0..` - missing dependency for `haskeline ==0.8.*`.

Perhaps I did too sloppy job testing it yesterday. Maybe some of the commits were not pushed yet at the point when I pulled. I just switch to it for a second since I was primarily working on something else.

Feel free to ping me if you need a help with this. I'm `turbo_MaCk#7903` on Discord and `turbo_MaCk` on IRC.
