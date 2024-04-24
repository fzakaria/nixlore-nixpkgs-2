From: "andrew222651" <andrew222651@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh adds unwanted entries to PATH
Date: Wed, 24 Apr 2024 09:20:05 +0000
Message-ID: <248978.c2074491778@nixpkgs.nixlore.dev>
In-Reply-To: <248978@nixpkgs.nixlore.dev>
References: <248978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248978#issuecomment-2074491778
X-GitHub-Login: andrew222651
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SamLukeYes since your PR was [reverted](https://github.com/NixOS/nixpkgs/pull/301449) is this issue still fixed?

ETA: looks ok but if anyone still has `dontWrapPythonPrograms = true` in their config they should probably remove it before upgrading xonsh or they may get https://github.com/NixOS/nixpkgs/issues/301444.
