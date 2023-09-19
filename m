From: "CRTified" <CRTified@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] nixos/sshd: Specify connection parameters for configuration validation
Date: Tue, 19 Sep 2023 14:04:34 +0000
Message-ID: <256090.c1725660189@nixpkgs.nixlore.dev>
In-Reply-To: <256090@nixpkgs.nixlore.dev>
References: <256090@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256090#issuecomment-1725660189
X-GitHub-Login: CRTified
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So, I've moved the validation to `system.checks`. ~~If I remember `nativeBuildInputs` vs. `buildInputs` correctly, that should also cross-"compile" correctly (using native tooling on the builder for config validation).~~

And I messed up the commits, one second please.
