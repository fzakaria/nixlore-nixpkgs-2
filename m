From: "mainrs" <mainrs@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: JetBrains products hang on launch
Date: Tue, 30 Nov 2021 00:00:15 +0000
Message-ID: <147788.c982141832@nixpkgs.nixlore.dev>
In-Reply-To: <147788@nixpkgs.nixlore.dev>
References: <147788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/147788#issuecomment-982141832
X-GitHub-Login: mainrs
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe NONREPARENTING only works on tiling window managers. My guess as to what's happening is that the startup image is empty. I'm not quite sure how that would happen (the startup image should be in the nix store). Have you tried removing your plugin path or your intellij config?

I don't think that I have set a config file path. The programs never started up on my system and didn't generate anything. Here is a `tree` of the nix store path: https://gist.github.com/mainrs/7ced8d422eaeb06457714b184ce2371e

__Edit:__ Found [this](https://mipav.cit.nih.gov/pubwiki/index.php/FAQ:_Why_do_I_get_an_exception_when_running_MIPAV_via_X11_forwarding_on_Linux%3F). I have no clue how to set Java properties for the JVM used when running IntelliJ though.

__Edit2:__ Doesn't seem to make any difference,.
