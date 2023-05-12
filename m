From: "nyanotech" <nyanotech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] modules/sshd: check for duplicate config keys
Date: Fri, 12 May 2023 13:26:51 +0000
Message-ID: <231467.c1545745258@nixpkgs.nixlore.dev>
In-Reply-To: <231467@nixpkgs.nixlore.dev>
References: <231467@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/231467#issuecomment-1545745258
X-GitHub-Login: nyanotech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not familiar with nix lang; there's probably a cleaner/better way to write this.

On a similar note, should we move the `extraConfig` contents to the top of the file? It would prevent values from being overridden by defaults if we add more defined settings later.
