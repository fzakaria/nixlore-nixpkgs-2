From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ryujinx
Date: Wed, 10 Feb 2021 02:12:54 +0000
Message-ID: <112607.c776386462@nixpkgs.nixlore.dev>
In-Reply-To: <112607@nixpkgs.nixlore.dev>
References: <112607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112607#issuecomment-776386462
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't seem to be an issue in nixpkgs, but rather [upstream](https://github.com/Ryujinx/Ryujinx/issues/1393). I assume you are using Wayland, in which you need to specify the `GDK_BACKEND` environment variable to be `x11`.

`nix run nixpkgs.ryujinx -c GDK_BACKEND=x11 Ryujinx` should work :)
