From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: home-assistant with many (all) components fails
Date: Fri, 20 May 2022 16:32:30 +0000
Message-ID: <173662.c1133102230@nixpkgs.nixlore.dev>
In-Reply-To: <173662@nixpkgs.nixlore.dev>
References: <173662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173662#issuecomment-1133102230
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Indeed, the output seemed to indicate that all of the paths of each component were being passed to a build script on the command line. I don't know if this issue is specific to this package or if it is innate to the way packages are build in Nix.
