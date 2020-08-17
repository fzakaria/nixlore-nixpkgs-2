From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kwin_x11 refuse to start, resulting in unusable GUI
Date: Mon, 17 Aug 2020 16:51:49 +0000
Message-ID: <95663.c674992607@nixpkgs.nixlore.dev>
In-Reply-To: <95663@nixpkgs.nixlore.dev>
References: <95663@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95663#issuecomment-674992607
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This error is caused by mixing different Qt major versions between your system and user profiles, with an old version of Plasma (and Qt) installed in the user profile. This is a common problem, and for this reason installing Plasma in the user profile is not a supported configuration.
