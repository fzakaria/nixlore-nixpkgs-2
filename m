From: "burdiyan" <burdiyan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update macOS SDK
Date: Mon, 13 Jun 2022 11:21:58 +0000
Message-ID: <101229.c1153794766@nixpkgs.nixlore.dev>
In-Reply-To: <101229@nixpkgs.nixlore.dev>
References: <101229@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101229#issuecomment-1153794766
X-GitHub-Login: burdiyan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We've been facing lots of issues lately because of the old macOS SDK for `x86_64-darwin`, to the point of thinking about abandoning Nix entirely. We mostly use it for keeping the development environment in sync, and we use Apply Silicon and Intel Macs, and Linux (not affecting this issue though) as well.

Because the SDK version on `aarch64` is newer than in `x86_64` many packages break, or need work arounds, so the experience is not consistent at all between the different machines.
