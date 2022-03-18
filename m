From: "FedX-sudo" <FedX-sudo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nix profile install .#libzip fails because there is no folder matching the "dev" output
Date: Fri, 18 Mar 2022 17:36:55 +0000
Message-ID: <164610.c1072639945@nixpkgs.nixlore.dev>
In-Reply-To: <164610@nixpkgs.nixlore.dev>
References: <164610@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/164610#issuecomment-1072639945
X-GitHub-Login: FedX-sudo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do think this is a bug in Nix itself, specifically related to how flakes are parsing the `output` parameter. I ran `nix profile install` on several packages with the outputs defined and got the same error, but don't get the error on any other packages.
