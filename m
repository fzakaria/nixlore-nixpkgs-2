From: "phaer" <phaer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] healthchecks: 2.2.1 -> 2.4.1, nixos/healthchecks: automatically invoke sudo in the wrapper
Date: Thu, 27 Oct 2022 21:38:14 +0000
Message-ID: <197989.r1159076269@nixpkgs.nixlore.dev>
In-Reply-To: <197989@nixpkgs.nixlore.dev>
References: <197989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197989#pullrequestreview-1159076269
X-GitHub-Login: phaer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Thanks! You'd need to adapt the nixos test for this service as well, the sudo-related change breaks it. It tests for that because an earlier version caused silent failures in healthchecks-manage shell, which is used by some of the bg jobs iirc.
