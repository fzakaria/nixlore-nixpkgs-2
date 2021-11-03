From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd: add {pre,post}StartElevated
Date: Wed, 03 Nov 2021 13:44:55 +0000
Message-ID: <144444.c959114394@nixpkgs.nixlore.dev>
In-Reply-To: <144444@nixpkgs.nixlore.dev>
References: <144444@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144444#issuecomment-959114394
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This module needs to model the existing config file more accurately before adding conveniences.
`ExecStart` and such should be a list of submodules and those submodules should generate the `+` and whatnot based on understandable, mergeable etc configs.
