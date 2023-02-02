From: "cyounkins" <cyounkins@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS power.ups module does not generate all needed config files
Date: Thu, 02 Feb 2023 18:18:47 +0000
Message-ID: <91681.c1414171079@nixpkgs.nixlore.dev>
In-Reply-To: <91681@nixpkgs.nixlore.dev>
References: <91681@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/91681#issuecomment-1414171079
X-GitHub-Login: cyounkins
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@justinmakes For secrets in nix config, I think the current recommendation is to put it in a separate file and not include it in the repo. See also https://github.com/NixOS/nixpkgs/issues/24288
