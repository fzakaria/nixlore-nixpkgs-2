From: "MaxHearnden" <MaxHearnden@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: nix-template-rpm
Date: Sun, 23 Apr 2023 23:43:26 +0000
Message-ID: <225096.c1519197000@nixpkgs.nixlore.dev>
In-Reply-To: <225096@nixpkgs.nixlore.dev>
References: <225096@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/225096#issuecomment-1519197000
X-GitHub-Login: MaxHearnden
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

if you are okay with flakes, try running `nix shell github:MaxHearnden/nixpkgs/5618660b323416de55485d1659deec5d490d3e44#nix-template-rpm`
or you could clone the nix-template-rpm branch locally from my repository at github.com/MaxHearnden/nixpkgs and run `nix-shell -p nix-template-rpm -I nixpkgs=.` from the git repository
