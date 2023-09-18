From: "khaled" <khaled@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode.fhs: won't start first time
Date: Mon, 18 Sep 2023 01:16:03 +0000
Message-ID: <246509.c1722638098@nixpkgs.nixlore.dev>
In-Reply-To: <246509@nixpkgs.nixlore.dev>
References: <246509@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/246509#issuecomment-1722638098
X-GitHub-Login: khaled
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This could be related to an [upstream issue](https://github.com/microsoft/vscode/issues/184124) with vscode.

[This workaround](https://www.reddit.com/r/swaywm/comments/16g5mug/vscode_crashes_in_wayland/k079b1w/) seems to fix it for me, at the expense of having a title bar that I don't want.
