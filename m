From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vscode: fix libdbusmenu on kde
Date: Tue, 14 Feb 2023 01:19:00 +0000
Message-ID: <210593.c1428958553@nixpkgs.nixlore.dev>
In-Reply-To: <210593@nixpkgs.nixlore.dev>
References: <210593@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210593#issuecomment-1428958553
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We test vscodium on vscode changes since `generic.nix` is shared and we only have `nixosTests.vscodium`.  It should be fine for the wayland test to fail (not regression), but it looks like this PR breaks the xorg test. :upside_down_face:

Not sure if it is a good idea to force use the portal, since the test provides a scenario where the file chooser may no longer open with the changes (I guess?) :thinking: 

- /cc #65449
