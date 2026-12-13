From: "keenanweaver" <keenanweaver@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] evelens: init at 1.5.5
Date: Sun, 13 Dec 2026 17:49:44 +0000
Message-ID: <601820.r6321189651@nixpkgs.nixlore.dev>
In-Reply-To: <601820@nixpkgs.nixlore.dev>
References: <601820@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/601820#pullrequestreview-6321189651
X-GitHub-Login: keenanweaver
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks for your contribution. Here are some observations.

I also noticed that on first launch it creates a desktop entry in `~/.local/share/applications` that uses the full nix store path for the unwrapped binary, which would be garbage collected every time it updates. I think we'll want to patch out that functionality altogether.
