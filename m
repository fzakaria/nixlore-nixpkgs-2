From: "kwohlfahrt" <kwohlfahrt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] houdini: 18.0 -> 18.5
Date: Sun, 25 Jul 2021 14:19:54 +0000
Message-ID: <131349.c886209108@nixpkgs.nixlore.dev>
In-Reply-To: <131349@nixpkgs.nixlore.dev>
References: <131349@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/131349#issuecomment-886209108
X-GitHub-Login: kwohlfahrt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@siraben could you show a bit more of the log from your build? It works for me, so I suspect you did not fetch the installer from https://sidefx.com.

Unfortunately it is not possible to do this automatically, since it requires agreeing to license conditions, so you need to download the installer manually and add it to the Nix store. Somebody did find an FTP host of the installers, but it didn't work reliably for me in #81113, so I haven't included it now. I might experiment a bit more with it in a separate PR.
