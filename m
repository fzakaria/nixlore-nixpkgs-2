From: "SamLukeYes" <SamLukeYes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xonsh adds unwanted entries to PATH
Date: Wed, 24 Apr 2024 13:37:35 +0000
Message-ID: <248978.c2074973486@nixpkgs.nixlore.dev>
In-Reply-To: <248978@nixpkgs.nixlore.dev>
References: <248978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/248978#issuecomment-2074973486
X-GitHub-Login: SamLukeYes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @SamLukeYes since your PR was [reverted](https://github.com/NixOS/nixpkgs/pull/301449) is this issue still fixed?
> 
> ETA: looks ok but if anyone still has `dontWrapPythonPrograms = true` in their config they should probably remove it before upgrading xonsh or they may get #301444.

To make it clear, `dontWrapPythonPrograms = true` was reapplied in https://github.com/NixOS/nixpkgs/pull/302385, while reverting https://github.com/NixOS/nixpkgs/pull/297628.
