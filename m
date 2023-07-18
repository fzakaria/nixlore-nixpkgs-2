From: "reckenrode" <reckenrode@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodejs: use a response file with llvm-ar
Date: Tue, 18 Jul 2023 18:35:06 +0000
Message-ID: <243683.c1640746909@nixpkgs.nixlore.dev>
In-Reply-To: <243683@nixpkgs.nixlore.dev>
References: <243683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243683#issuecomment-1640746909
X-GitHub-Login: reckenrode
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I [commented][1] in #241852, but to follow up here. It built for me locally, but the build required ~30 GiB of space. The error in the Hydra log suggests the builder lacks enough free disk space to build nodejs_20.

[1]: https://github.com/NixOS/nixpkgs/pull/241852#issuecomment-1640743036
