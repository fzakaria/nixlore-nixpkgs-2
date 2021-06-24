From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] scli: pass python dependencies directly
Date: Thu, 24 Jun 2021 10:44:33 +0000
Message-ID: <128000.c867534269@nixpkgs.nixlore.dev>
In-Reply-To: <128000@nixpkgs.nixlore.dev>
References: <128000@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/128000#issuecomment-867534269
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In e.g. https://github.com/NixOS/nixpkgs/blob/1f76c234b9942bff08e009bbe46114e2ee327ee3/pkgs/servers/mautrix-telegram/default.nix, you can see that in order to use a specific version of a Python dependency the argument should be `python3`. To be prepared for this eventuality it's best to use the pattern right away.
