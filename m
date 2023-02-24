From: "MathiasSven" <MathiasSven@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vscode-fhs run from nix develop cannot launch terminal or extensions with binaries
Date: Fri, 24 Feb 2023 16:50:41 +0000
Message-ID: <169464.c1444004061@nixpkgs.nixlore.dev>
In-Reply-To: <169464@nixpkgs.nixlore.dev>
References: <169464@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/169464#issuecomment-1444004061
X-GitHub-Login: MathiasSven
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Is there potentially a roundabout way to fix this in which the binary is wrapped with its own libraries to avoid this issue? I have run many binaries inside of `vscode-fhs` but only recently did I see one that didn't work. This of course at the cost of having multiple versions of the same library taking up space on the nix store
