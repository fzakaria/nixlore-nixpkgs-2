From: "ondt" <ondt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] rust-rover: init at 2023.2-EAP
Date: Fri, 15 Sep 2023 11:45:02 +0000
Message-ID: <255171.c1721140346@nixpkgs.nixlore.dev>
In-Reply-To: <255171@nixpkgs.nixlore.dev>
References: <255171@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255171#issuecomment-1721140346
X-GitHub-Login: ondt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There was an issue (https://github.com/intellij-rust/intellij-rust/issues/8197) caused by them running a NixOS-incompatible binary to facilitate proc macro expansion, and it had to be patched or `nix-ld` had to be installed to fix the problem. 

This could be a great opportunity to add a workaround for this issue on our end (if it hasn't already been fixed).
