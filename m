From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Document and test handling of socket-activated services
Date: Sun, 27 Feb 2022 16:36:03 +0000
Message-ID: <161838.c1053609188@nixpkgs.nixlore.dev>
In-Reply-To: <161838@nixpkgs.nixlore.dev>
References: <161838@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161838#issuecomment-1053609188
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I removed most of the logic after a longer discussion with Robert. We came to the conclusion that there was no way we can keep up with the race-free nature of the current behavior (please correct me if I got your points wrong).
This would be possible if systemd blessed us with some magic way, but as of writing this comment, it's not.

So this PR mostly adds test cases and proper docs for handling of socket-activated units and leaves the current logic intact.
