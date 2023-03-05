From: "marsam" <marsam@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] netdata: fix netdata-go-plugins package name
Date: Sun, 05 Mar 2023 21:22:53 +0000
Message-ID: <219741.c1455210416@nixpkgs.nixlore.dev>
In-Reply-To: <219741@nixpkgs.nixlore.dev>
References: <219741@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/219741#issuecomment-1455210416
X-GitHub-Login: marsam
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>The gomodule thing, are you sure about that?

Yes, it should okay since currently they are the same https://github.com/NixOS/nixpkgs/blob/6082d5bd0ad4a32e488c0f0e8398ff34aef283d6/pkgs/top-level/all-packages.nix#L24226
Also, this would help us when we move to Go 1.20, since it's used by upstream https://github.com/netdata/go.d.plugin/blob/v0.51.2/go.mod#L3
