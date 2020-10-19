From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] Add --rev to update-source-version, add a generic unstable updater
Date: Mon, 19 Oct 2020 21:17:00 +0000
Message-ID: <101083.r512152238@nixpkgs.nixlore.dev>
In-Reply-To: <101083@nixpkgs.nixlore.dev>
References: <101083@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101083#pullrequestreview-512152238
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I like the u-s-v change.

The update script itself looks fine. But we might want to implement it using `genericUpdater`, cc @romildo. Though it might need changes before it is usable (e.g. make it more flexible, do not create `fileForGitCommands` now that `update.nix` supports auto-comitting).
