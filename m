From: "stuebinm" <stuebinm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: mattermost service: how to specify secrets?
Date: Mon, 15 Mar 2021 14:54:07 +0000
Message-ID: <116421@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116421
X-GitHub-Login: stuebinm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The mattermost module has an option to make mattermost's config immutable (`services.mattermost.mutableConfig = false`), and specify the server's entire config via the module / `extraConfig` hook. Doing this, however, I cannot figure out a way of then specifying secrets (e.g. the password for mattermost's mail account) without putting them in the nix store, which is world-readable.

Have I missed something, or is there currently really no way to do that?

---
GitHub: https://github.com/NixOS/nixpkgs/issues/116421
