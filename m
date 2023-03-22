From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] rustPlatform.importCargoLock: handle workspace Cargo.toml false positives
Date: Wed, 22 Mar 2023 16:57:49 +0000
Message-ID: <222558.r1353086833@nixpkgs.nixlore.dev>
In-Reply-To: <222558@nixpkgs.nixlore.dev>
References: <222558@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/222558#pullrequestreview-1353086833
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

tested with
```bash
nix build github:nix-community/nurl --override-input nixpkgs github:deeunderscore/nixpkgs/fix/cargo-workspace-false-positive
```

Reviewed-by: figsoda <figsoda@users.noreply.github.com>
