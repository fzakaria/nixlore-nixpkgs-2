From: "musjj" <musjj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Anki does not pick up gtk theme
Date: Sat, 22 Jul 2023 20:20:48 +0000
Message-ID: <126630.c1646664729@nixpkgs.nixlore.dev>
In-Reply-To: <126630@nixpkgs.nixlore.dev>
References: <126630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126630#issuecomment-1646664729
X-GitHub-Login: musjj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

IIRC, Anki uses a lot of webviews for its UI so even if the GTK/Qt theme is working, only a small portion of the UI will be themed. I think the only way to properly theme it is to use plugins.

This is based on my experience on Arch, since GTK/Qt theme is currently not working on NixOS for me (https://github.com/NixOS/nixpkgs/issues/244895)
