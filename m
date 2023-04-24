From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nodejs builds different on my system, compared to inside a docker container
Date: Mon, 24 Apr 2023 11:04:38 +0000
Message-ID: <227804.c1519921610@nixpkgs.nixlore.dev>
In-Reply-To: <227804@nixpkgs.nixlore.dev>
References: <227804@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/227804#issuecomment-1519921610
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

After looking into that, it seems this might be misleading, can you actually run `nix-shell -p nix-info --run "nix-info -m"` in the Docker container so we can be certain it's running 21.05 or something else?
