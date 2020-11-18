From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sourceInputCompletionHook: init
Date: Wed, 18 Nov 2020 23:39:59 +0000
Message-ID: <104225.c730026035@nixpkgs.nixlore.dev>
In-Reply-To: <104225@nixpkgs.nixlore.dev>
References: <104225@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104225#issuecomment-730026035
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

definitely looks related, but need to verify if the completions actually work. For stdenv, there's really no need to add shell completion, so I would be suprised if it was sourcing shell completion for normal nix builds.
