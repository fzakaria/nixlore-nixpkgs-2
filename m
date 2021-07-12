From: "tuxinaut" <tuxinaut@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: sway does not start with EGL_NOT_INITIALIZED error
Date: Mon, 12 Jul 2021 08:44:38 +0000
Message-ID: <128469.c878091010@nixpkgs.nixlore.dev>
In-Reply-To: <128469@nixpkgs.nixlore.dev>
References: <128469@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128469#issuecomment-878091010
X-GitHub-Login: tuxinaut
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@primeos 

> Seems like you're hitting the issues described in #119558 and #120325. Try to make sure to use the same Nixpkgs revisions for NixOS and home-manager, that should fix it. This new limitation should likely also be mentioned in the home-manager documentation for Sway.

~~First, thank you very much for spending time on this issue. Second I don't get what you exactly mean :cry:~~

~~To use e.g 21.05 version for both nixos and home-manage :thinking: ?~~

Sorry for the noise, I answered my question myself. I switched back from unstable to 21.05 and forgot to switch the `sway` package back from `unstable` to normal in my `home-manager` configuration :facepalm: after doing this everything works as expected :smile:
