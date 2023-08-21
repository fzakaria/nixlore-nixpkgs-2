From: "ic4-y" <ic4-y@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helmfile does not recognize helm plugins
Date: Mon, 21 Aug 2023 16:55:20 +0000
Message-ID: <217768.c1686691895@nixpkgs.nixlore.dev>
In-Reply-To: <217768@nixpkgs.nixlore.dev>
References: <217768@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/217768#issuecomment-1686691895
X-GitHub-Login: ic4-y
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the quick feedback! I think there is not much of a strategy there to be honest. I even believe that for making shells like this there is no technical difference between the two. In the back of my mind however I had saved somewhere that `buildInputs` is stuff you want available run-time, but `nativeBuildInputs` compile-time stuff. So I kinda separated the helm stuff out that I actually wanna work with inside the shell.

And the only reason why I put `bashInteractive` in there at all is that I use it in all shells where I might want to open `vscode` inside. Not sure if this is actually needed any longer.
