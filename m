From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] VSCode, VSCodium 1.78.2 + cleanups
Date: Tue, 16 May 2023 23:45:58 +0000
Message-ID: <232280.c1550493555@nixpkgs.nixlore.dev>
In-Reply-To: <232280@nixpkgs.nixlore.dev>
References: <232280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/232280#issuecomment-1550493555
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Why drop armhf?

[The build fails](https://github.com/VSCodium/vscodium/actions/runs/4931544043/jobs/8813702038). I imagine the story is similar to https://github.com/VSCodium/vscodium/issues/1072 that upstream has no time to investigate and can be re-enabled once "someone knows how to fix" :upside_down_face: Personally fine for me not to wait for it

(The wayland aarch64-linux test timeout is an [existing one](https://github.com/NixOS/nixpkgs/issues/207234))
