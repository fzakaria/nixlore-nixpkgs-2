From: "Binary-Eater" <Binary-Eater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.nvidia_x11: 515.65.01 -> 515.76
Date: Sun, 23 Oct 2022 06:15:27 +0000
Message-ID: <195843.c1288018709@nixpkgs.nixlore.dev>
In-Reply-To: <195843@nixpkgs.nixlore.dev>
References: <195843@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/195843#issuecomment-1288018709
X-GitHub-Login: Binary-Eater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice to develop a better practice for what NVIDIA driver versions are permitted to be backported for a NixOS release. In this case since its a minor version bump, I think the conversation is simple. There could be cases in the future where we see kernel API/header support only added in a new major version (and if so and that version is provided in a release's channel, I think the backport should still be made even if it's a major version bump, or at least provided in some other derivation similar to beta).
