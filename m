From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/systemd-user: call systemd-tmpfiles during activation
Date: Tue, 29 Aug 2023 10:27:59 +0000
Message-ID: <251684.r1600030210@nixpkgs.nixlore.dev>
In-Reply-To: <251684@nixpkgs.nixlore.dev>
References: <251684@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251684#pullrequestreview-1600030210
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

LGTM. Can you extend `nixos/tests/user-activation-scripts.nix` so it also tests for these tmpfiles to be applied?
