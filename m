From: "lilyinstarlight" <lilyinstarlight@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nodePackages: add aliases
Date: Thu, 04 May 2023 23:14:23 +0000
Message-ID: <229639.c1535517354@nixpkgs.nixlore.dev>
In-Reply-To: <229639@nixpkgs.nixlore.dev>
References: <229639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229639#issuecomment-1535517354
X-GitHub-Login: lilyinstarlight
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've updated the implementation to pass in `pkgs` to allow for aliasing outside of the package set (so the `github-copilot-cli` throw was converted back to a silent alias when `config.allowAliases = true`). I also made a quick update to `maintainers/scripts/remove-old-aliases.py` so that it would work for quoted attr keys

Let me know if this needs anything else!
