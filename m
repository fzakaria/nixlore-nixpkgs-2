From: "aidalgol" <aidalgol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] peroxide: init at 0.5.0
Date: Fri, 23 Dec 2022 19:46:50 +0000
Message-ID: <181013.c1364273256@nixpkgs.nixlore.dev>
In-Reply-To: <181013@nixpkgs.nixlore.dev>
References: <181013@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/181013#issuecomment-1364273256
X-GitHub-Login: aidalgol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I made a few changes to the module and pushed them [here](https://github.com/NixOS/nixpkgs/commit/718330473c125f40831a5833bdee92e37835384b). Please either add this commit to yours or squash it together.

I have manually combined your changes from that commit into the pending changes I had locally.  A few changes I did not bring over:
- Renaming the let binding `settingsFormat` to `format`.
  When I see just `format` I think of format strings, so I find the current name clearer.
- `environment.systemPackages = [ cfg.package ];`
  This does not seem to be necessary, or a convention that other NixOS modules follow.
- Code rearranging.


Once I have your approval, I will rebase against current `master`.
