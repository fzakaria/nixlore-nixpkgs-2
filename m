From: "sheenobu" <sheenobu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mednaffe unable to find mednafen
Date: Thu, 21 Jan 2021 06:34:24 +0000
Message-ID: <110072.c764415863@nixpkgs.nixlore.dev>
In-Reply-To: <110072@nixpkgs.nixlore.dev>
References: <110072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/110072#issuecomment-764415863
X-GitHub-Login: sheenobu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You know that could have been my problem too... .config/mednaffe.conf caches a /nix/store path that can and will go out of date.
