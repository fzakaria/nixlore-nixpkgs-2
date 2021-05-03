From: "lukegb" <lukegb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] airsonic: force use of jre8
Date: Mon, 03 May 2021 16:40:55 +0000
Message-ID: <121558.c831384469@nixpkgs.nixlore.dev>
In-Reply-To: <121558@nixpkgs.nixlore.dev>
References: <121558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121558#issuecomment-831384469
X-GitHub-Login: lukegb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @lukegb I added a test for the module. It fails without the fix for jre8, and succeeds with the fix. The one concern I have is that I don't know how to make the test time out because the systemd service just boot-loops in the unfixed case.

Oh nice! Thanks for doing that :)

On Hydra, it'll time out eventually. OfBorg has a build timeout eventually as well, so that's probably fine.

Can you please add your test to the airsonic package's passthru.tests attribute (https://nixos.org/manual/nixpkgs/unstable/#var-meta-tests)? Thanks!
