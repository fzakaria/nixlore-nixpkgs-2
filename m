From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] home-assistant: add allowlist_external_dirs to systemd unit ReadWritePaths
Date: Sat, 28 Nov 2020 23:27:48 +0000
Message-ID: <104268.c735304427@nixpkgs.nixlore.dev>
In-Reply-To: <104268@nixpkgs.nixlore.dev>
References: <104268@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104268#issuecomment-735304427
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I noticed test flakyness on my own server too some times. Sometimes a second nixos-rebuild is needed then it works fine. I think there is some kind of race in the home assistant integration tests
