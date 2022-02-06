From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ungoogled-chromium: inherit upstream's build flags
Date: Sun, 06 Feb 2022 14:06:07 +0000
Message-ID: <158270.c1030839457@nixpkgs.nixlore.dev>
In-Reply-To: <158270@nixpkgs.nixlore.dev>
References: <158270@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158270#issuecomment-1030839457
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt I haven't done a complete build with just `enable_nacl_nonsfi` removed, but it can at least finish the configure phase, which is where to error occured before.

I've opened a PR: https://github.com/NixOS/nixpkgs/pull/158359
