From: "n8henrie" <n8henrie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nokogiri build failure when building ruby+rails environment
Date: Wed, 22 Mar 2023 23:32:21 +0000
Message-ID: <190084.c1480386149@nixpkgs.nixlore.dev>
In-Reply-To: <190084@nixpkgs.nixlore.dev>
References: <190084@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/190084#issuecomment-1480386149
X-GitHub-Login: n8henrie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kirillrdy thanks for your input! I worked around with `BUNDLE_FORCE_RUBY_PLATFORM=true nix run nixpkgs#bundix -- --lock` as detailed in <https://discourse.nixos.org/t/issues-with-nix-reproducibility-on-macos-trying-to-build-nokogiri-ruby-error-unknown-warning-option/22019/9>, has been working fine since then.
