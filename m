From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to `nixos-rebuild switch` on 21.11; HTTP 403 downloading a blob from Intel
Date: Sat, 02 Apr 2022 02:55:42 +0000
Message-ID: <166886.c1086519301@nixpkgs.nixlore.dev>
In-Reply-To: <166886@nixpkgs.nixlore.dev>
References: <166886@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166886#issuecomment-1086519301
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

weird, it looks like its now available via http only but in 2019 it was changed to download via https because http didn't work https://github.com/NixOS/nixpkgs/pull/62097
