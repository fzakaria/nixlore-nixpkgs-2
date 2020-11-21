From: "dhess" <dhess@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildRustPackage: add support for parallel build
Date: Sat, 21 Nov 2020 00:55:10 +0000
Message-ID: <95622.c731478908@nixpkgs.nixlore.dev>
In-Reply-To: <95622@nixpkgs.nixlore.dev>
References: <95622@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95622#issuecomment-731478908
X-GitHub-Login: dhess
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just a regular `nix-build`. It appears to be running about 2 x `max-jobs` x `cores` ~jobs~ processes.
