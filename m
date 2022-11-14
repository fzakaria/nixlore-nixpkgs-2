From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mistake in cinnamon.nix
Date: Mon, 14 Nov 2022 06:08:41 +0000
Message-ID: <201078.c1313143599@nixpkgs.nixlore.dev>
In-Reply-To: <201078@nixpkgs.nixlore.dev>
References: <201078@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/201078#issuecomment-1313143599
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is fixed in NixOS Unstable in https://github.com/NixOS/nixpkgs/commit/1abe15cfa5a8f720b7cc4e44d470e57023e13eb1, and should be part of NixOS 22.11 (which will be released in this month), it is unclear to me whether changing a default set up is okay on stable branch so I didn't do a backport. But I guess you can just add `xed-editor` in your `environment.systemPackages` for now.
