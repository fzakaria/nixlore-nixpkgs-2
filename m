From: "aacebedo" <aacebedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] papirus-icon-theme: add color option
Date: Sun, 10 Jul 2022 19:52:35 +0000
Message-ID: <180555.c1179788167@nixpkgs.nixlore.dev>
In-Reply-To: <180555@nixpkgs.nixlore.dev>
References: <180555@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180555#issuecomment-1179788167
X-GitHub-Login: aacebedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@romildo
I checked in my original install of the package and blue is the default color of upstream (symlinks are set on blue by default even in the original repo https://github.com/PapirusDevelopmentTeam/papirus-icon-theme). That was the reason why I chose it as the default value of the `color` argument.

I agree with you that it may be a better solution to rely on an undefined value and let the original repo decide for the user in case no color was chosen.

I need to learn how I handle an undefined value in nix before making another PR if it is ok for you.
