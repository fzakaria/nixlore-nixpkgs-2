From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildGoModule might produce different checksum depending on the platform (linux <> darwin)
Date: Fri, 16 Jul 2021 23:52:05 +0000
Message-ID: <129730.c881775539@nixpkgs.nixlore.dev>
In-Reply-To: <129730@nixpkgs.nixlore.dev>
References: <129730@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/129730#issuecomment-881775539
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'd be a bit concerned that any normalization we do ourselves may end up causing more problems with other workarounds or the `go` 1.17 vendor changes, especially if we end up with 1.17 as default on linux and keeping 1.16 for darwin.

I think I've got a fix that just uses `go` itself, I'll open a PR in the next couple of days.
