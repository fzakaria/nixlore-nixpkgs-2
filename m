From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] buildGoModule: copy vendor instead of symlinking
Date: Sun, 01 Nov 2020 23:34:34 +0000
Message-ID: <101374.c720169809@nixpkgs.nixlore.dev>
In-Reply-To: <101374@nixpkgs.nixlore.dev>
References: <101374@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101374#issuecomment-720169809
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We should have new versions of `go` in the next day or two. I'll merge the `buildGoModule` copy vendor commits with the version bumps and do `trimpath` in another PR.
