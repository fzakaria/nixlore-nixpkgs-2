From: "Gabriella439" <Gabriella439@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] darwin.builder: init
Date: Mon, 02 Jan 2023 16:19:54 +0000
Message-ID: <206951.c1369071998@nixpkgs.nixlore.dev>
In-Reply-To: <206951@nixpkgs.nixlore.dev>
References: <206951@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206951#issuecomment-1369071998
X-GitHub-Login: Gabriella439
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NiklasGollenstede: The only reason it says port 22 is required is because I thought it was a limitation of Nix's remote builder functionality (rather than a limitation of the VM).  Are you saying that there's a way for Nix to specify a non-default port for a remote builder in the builder spec?

I like the `autologinUser` idea, though, and created a pull request: https://github.com/NixOS/nixpkgs/pull/208772
