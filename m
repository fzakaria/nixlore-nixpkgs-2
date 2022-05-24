From: "waldheinz" <waldheinz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-boot: fix systemd-boot-builder dowgrade to fail
Date: Tue, 24 May 2022 10:42:23 +0000
Message-ID: <172849.c1135754138@nixpkgs.nixlore.dev>
In-Reply-To: <172849@nixpkgs.nixlore.dev>
References: <172849@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172849#issuecomment-1135754138
X-GitHub-Login: waldheinz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I improved the commit with what @mweinelt suggestend and additionally renamed the variables to have `available_` (what we'd like to update to) and `installed_` (what's currently installed) prefixes, making the code easier to follow.
