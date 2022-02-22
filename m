From: "piegamesde" <piegamesde@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] [RFC] treewide: some desktop file cleanups
Date: Tue, 22 Feb 2022 20:37:32 +0000
Message-ID: <161374.r890334111@nixpkgs.nixlore.dev>
In-Reply-To: <161374@nixpkgs.nixlore.dev>
References: <161374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161374#pullrequestreview-890334111
X-GitHub-Login: piegamesde
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Change generally looks good, but I have a few nits:

- This does not appear to be backwards compatible, so it should be posted in https://discourse.nixos.org/t/breaking-changes-announcement-for-unstable/17574
- Please add a few code comments explaining the most critical sections, what is happening and why.
- Same thing would be cool for the commit message as well
