From: "cole-h" <cole-h@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] crate2nix: 0.9.0 -> 0.10.0
Date: Fri, 18 Jun 2021 17:07:36 +0000
Message-ID: <127288.r687599152@nixpkgs.nixlore.dev>
In-Reply-To: <127288@nixpkgs.nixlore.dev>
References: <127288@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/127288#pullrequestreview-687599152
X-GitHub-Login: cole-h
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

The release notes say "Warning: This release does not work on Mac OS with a recent nixpkgs. Help wanted.", so I don't think this should be merged... Or, at the very least, it should be marked broken on darwin (`broken = stdenv.isDarwin;`) before it is.
