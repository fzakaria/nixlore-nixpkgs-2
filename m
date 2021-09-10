From: "smcv" <smcv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Steam: embeddedd browser not working with latest update
Date: Fri, 10 Sep 2021 14:11:59 +0000
Message-ID: <137279.c916935581@nixpkgs.nixlore.dev>
In-Reply-To: <137279@nixpkgs.nixlore.dev>
References: <137279@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/137279#issuecomment-916935581
X-GitHub-Login: smcv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yes, this is the same as ValveSoftware/steam-runtime#462. https://github.com/ValveSoftware/steam-runtime/issues/462#issuecomment-916928320 has some suggestions for things the NixOS packaging can do to resolve this.

As with the SteamLinuxRuntime compatibility saga, we are not deliberately breaking NixOS, but NixOS is so unusual that changes made to fix other distributions are relatively likely to break it.
