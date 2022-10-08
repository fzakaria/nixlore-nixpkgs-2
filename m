From: "Enzime" <Enzime@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] 1password-gui: add macOS builds and unify beta
Date: Sat, 08 Oct 2022 11:59:09 +0000
Message-ID: <195037.c1272302631@nixpkgs.nixlore.dev>
In-Reply-To: <195037@nixpkgs.nixlore.dev>
References: <195037@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195037#issuecomment-1272302631
X-GitHub-Login: Enzime
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@maxeaubrey somewhat, 1Password 8 refuses to launch as an application if the files aren’t in `/Applications`, but if you run `$out/Applications/1Password.app/Contents/MacOS/1Password` directly it will launch. Despite it not launching as an application, I think there is still value in packaging the application as a `nix-darwin` module could handle the logic of putting the application in `/Applications` (something I had to do for Karabiner-Elements as system extensions must reside in `/Applications`)
