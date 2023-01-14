From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: pull OOMPolicy patches for sessions
Date: Sat, 14 Jan 2023 12:18:14 +0000
Message-ID: <210687.r1248759381@nixpkgs.nixlore.dev>
In-Reply-To: <210687@nixpkgs.nixlore.dev>
References: <210687@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210687#pullrequestreview-1248759381
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Please ping systemd-stable to backport https://github.com/systemd/systemd/pull/25385.

We usually don't backport non-NixOS-specific patches manually, but instead make sure they end up in systemd-stable.
