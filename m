From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/switch-to-configuration: Proper unit file parser and clean/fix lower part of the script
Date: Thu, 20 Jan 2022 16:09:25 +0000
Message-ID: <154809.c1017665872@nixpkgs.nixlore.dev>
In-Reply-To: <154809@nixpkgs.nixlore.dev>
References: <154809@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154809#issuecomment-1017665872
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A classic while writing the test: I found that the current behaviour that detects whether a unit is in auto-restart was broken. This is now fixed and slightly refactored (second commit) and a proper test case is added.
