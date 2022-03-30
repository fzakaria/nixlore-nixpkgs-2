From: "mdlayher" <mdlayher@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/zrepl: note about systemd unit, add snapshot test
Date: Wed, 30 Mar 2022 12:51:55 +0000
Message-ID: <166291.c1083101639@nixpkgs.nixlore.dev>
In-Reply-To: <166291@nixpkgs.nixlore.dev>
References: <166291@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166291#issuecomment-1083101639
X-GitHub-Login: mdlayher
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@cole-h my apologies, I had a misunderstanding of how this all worked. The current configuration adapts the upstream unit in the package file, and only overrides are defined in the module here.

I note on my server that the upstream unit is present when I `systemctl cat zrepl`. It wouldn't be a bad idea to revisit some of the TODOs and such, but for the time being my immediate concerns about hardening the unit file are already resolved.

I'll keep this PR around for the new note and tests.
