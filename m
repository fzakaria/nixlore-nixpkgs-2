From: "Schweber" <Schweber@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: fishPlugins.grc error regarding cat
Date: Sat, 28 Jan 2023 07:22:58 +0000
Message-ID: <208597.c1407317905@nixpkgs.nixlore.dev>
In-Reply-To: <208597@nixpkgs.nixlore.dev>
References: <208597@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/208597#issuecomment-1407317905
X-GitHub-Login: Schweber
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ha, you finally made me use home-manager! 😉

With home-manager it works. Previously, i installed the fishPlugins as environmentPackages and configured fish the ordinary way via its `config.fish` file. All other Plugins from Nixos worked fine but the `grcPlugin` doesn't because of the error with `cat`. 

So i guess that this could be fixed but i'm no expert.
