From: "kashw2" <kashw2@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ytui-music is not working on my end
Date: Fri, 29 Sep 2023 15:25:56 +0000
Message-ID: <258033.c1741070349@nixpkgs.nixlore.dev>
In-Reply-To: <258033@nixpkgs.nixlore.dev>
References: <258033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/258033#issuecomment-1741070349
X-GitHub-Login: kashw2
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could update to the `main` tag. The only worry I have is breaking interop with tools like nix-update.

In the case of nix-update my main concern would be it getting the tag wrong and updating to the wrong version if ever upstream was to start using proper semver or another numerical versioning scheme after the main tag and associated release.

For example, we update the version to match the main tag upstream and upstream releases 3.0.0. I'm not sure if nix-update would update the package to 3.0.0 as desired or if it'd keep it as main.

I'll look into this and see what the best route to take would be to fix this.
