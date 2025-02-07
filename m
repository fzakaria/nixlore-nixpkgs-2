From: "donovanglover" <donovanglover@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] open-jtalk: init at 1.11
Date: Fri, 07 Feb 2025 20:15:31 +0000
Message-ID: <203607.rc1947132577@nixpkgs.nixlore.dev>
In-Reply-To: <203607.patch.a9f96e7e4e20@nixpkgs.nixlore.dev>
References: <203607@nixpkgs.nixlore.dev> <203607.patch.a9f96e7e4e20@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/203607#discussion_r1947132577
X-GitHub-Login: donovanglover
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix b/pkgs/by-name/ht/hts-voice-nitech-jp-atr503-m001/package.nix

Should voices be under `hts-voices` to avoid highly specific package names like `hts-voice-nitech-jp-atr503-m001`? Closure size shouldn't be an issue.
