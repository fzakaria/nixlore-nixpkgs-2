From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at version 0.1.21
Date: Fri, 17 Mar 2023 02:31:16 +0000
Message-ID: <221090.c1473025269@nixpkgs.nixlore.dev>
In-Reply-To: <221090@nixpkgs.nixlore.dev>
References: <221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221090#issuecomment-1473025269
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Seems like GitHub Copilot CLI got updated to 0.1.22 yesterday.

> error: cannot evaluate a function that has an argument without a value ('pkgs')

Please try `nix-build -A nodePackages."@githubnext/github-copilot-cli"`:

```
nix-build -A nodePackages."@githubnext/github-copilot-cli"                                                                                                                                                                                                                                                                                                                                                                                                                                                          
/nix/store/2sf80qlj4jf36djmw4i9ch73s3ha8m92-_at_githubnext_slash_github-copilot-cli-0.1.22
```
