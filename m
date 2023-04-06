From: "stepbrobd" <stepbrobd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] github-copilot-cli: init at version 0.1.21
Date: Thu, 06 Apr 2023 18:48:46 +0000
Message-ID: <221090.c1499479257@nixpkgs.nixlore.dev>
In-Reply-To: <221090@nixpkgs.nixlore.dev>
References: <221090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/221090#issuecomment-1499479257
X-GitHub-Login: stepbrobd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

i think you did everything correctly.

`pkgs/development/node-packages/main-programs.nix` is just telling nix package `"@githubnext/github-copilot-cli"` will produce an executable, and the executable name is `"github-copilot-cli"`.
