From: "CyberShadow" <CyberShadow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Documentation for `boot.loader.timeout` doesn't match behavior in `iso-image.nix`
Date: Fri, 12 Jul 2024 05:54:15 +0000
Message-ID: <207289.c2224784083@nixpkgs.nixlore.dev>
In-Reply-To: <207289@nixpkgs.nixlore.dev>
References: <207289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207289#issuecomment-2224784083
X-GitHub-Login: CyberShadow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> which I interpret as meaning "boot immediately without waiting"

@n8henrie  I don't think that's correct. See these lines in the syslinux source code:

> `    /* Note: for both key_timeout and timeout == 0 means no limit */`

and

> `while (!cm->timeout || timeout_left) {`
