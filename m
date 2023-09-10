From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: VSCode is missing code-tunnel binary
Date: Sun, 10 Sep 2023 10:19:51 +0000
Message-ID: <250794.c1712774740@nixpkgs.nixlore.dev>
In-Reply-To: <250794@nixpkgs.nixlore.dev>
References: <250794@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/250794#issuecomment-1712774740
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A quick try gave me message like `/home/bobby285271/.vscode/cli/servers/Stable-8b617bd08fd9e3fc94d14adb8d358b56e3f72314.staging/server/node: cannot execute: required file not found`, the related code is https://github.com/microsoft/vscode/commit/5cc83f79943d1de0abefa00d650a2533e30be99a.

I am thinking of something like https://github.com/NixOS/nixpkgs/blob/abc15c7f/pkgs/applications/editors/vscode/extensions/ms-vscode-remote.remote-ssh/default.nix#L18 ? I am not sure.
