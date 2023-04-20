From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] nixos/firefox: add more options
Date: Thu, 20 Apr 2023 17:35:11 +0000
Message-ID: <201033.c1516703653@nixpkgs.nixlore.dev>
In-Reply-To: <201033@nixpkgs.nixlore.dev>
References: <201033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201033#issuecomment-1516703653
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmh, the way this is currently wired together doesn't allow passing `nixpkgs.config.firefox` additional, not-yet-wired-into-the-module-system native messaging hosts: https://github.com/NixOS/nixpkgs/issues/227303. Would welcome any input :-)
