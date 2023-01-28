From: "NickCao" <NickCao@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-watch: fix darwin build
Date: Sat, 28 Jan 2023 05:30:52 +0000
Message-ID: <213072.c1407298353@nixpkgs.nixlore.dev>
In-Reply-To: <213072@nixpkgs.nixlore.dev>
References: <213072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213072#issuecomment-1407298353
X-GitHub-Login: NickCao
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The easy way is to completely remove the inherit, then use `darwin.apple_sdk.frameworks.SomeFramework` directly in `default.nix`, see `pkgs/applications/editors/amp/default.nix` for an example. But there's currently little benefit in doing this, leaving it as-is is also fine.
