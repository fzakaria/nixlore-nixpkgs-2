From: "mfrischknecht" <mfrischknecht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: slimserver fails to communicate with Spotify on Raspberry Pi 4
Date: Fri, 15 Jan 2021 11:57:11 +0000
Message-ID: <109270.c760899985@nixpkgs.nixlore.dev>
In-Reply-To: <109270@nixpkgs.nixlore.dev>
References: <109270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/109270#issuecomment-760899985
X-GitHub-Login: mfrischknecht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I just realized I failed to mention the most important thing: With the `spotty` helper binary building, the Spotify plugin for `slimserver` actually works. I simply had to add it to the [wrapProgram](https://github.com/mfrischknecht/nixpkgs/blob/599552be1efbd783eed743b91fecfda159222c48/pkgs/servers/slimserver/default.nix#L92) call, and the plugin picked up the right binary.

![Screenshot_2021-01-15 Logitech Media Server](https://user-images.githubusercontent.com/7261570/104724481-02632c80-5731-11eb-90c4-76e7bfc26749.png)
