From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] xcodes: build from source
Date: Sun, 31 Dec 2023 02:41:34 +0000
Message-ID: <245205.c1872653599@nixpkgs.nixlore.dev>
In-Reply-To: <245205@nixpkgs.nixlore.dev>
References: <245205@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/245205#issuecomment-1872653599
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing! I tracked down the hash mismatch to a bug in swiftpm2nix. Hopefully it should be reproducible for you now?
