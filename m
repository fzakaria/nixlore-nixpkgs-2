From: "Izorkin" <Izorkin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/mastodon: update SystemCallFilters
Date: Tue, 27 Apr 2021 19:39:44 +0000
Message-ID: <120913.c827868247@nixpkgs.nixlore.dev>
In-Reply-To: <120913@nixpkgs.nixlore.dev>
References: <120913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120913#issuecomment-827868247
X-GitHub-Login: Izorkin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

These errors began to appear after this PR #120530. I didn't immediately notice them. After re-checking, I updated the SystemCallFilters.
`ruby` process (`mastodno-web` and `mastodon-sidekiq`) requires `@privileged` and `@memlock`. For the process `ffmpeg` requires `@resources`.
