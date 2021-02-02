From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 02 Feb 2021 16:24:03 +0000
Message-ID: <110813.c771759060@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-771759060
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 I have regenerated the entire package set against a more recent version of the master branch.

Moreover, I have left `zigbee2mqtt` out of the generation process -- it is still deployable, but it uses node2nix 1.8.0's node-env.nix. When I run `nixpkgs-review` locally, I don't seem to run into this evaluation error that suggests infinite recursion.

@turboMaCk can you also take another look at this PR? Since this is an high impact change, I could use a second pair of eyes.

@raboof Maybe you can check as well, since previously you have noticed the issue.
