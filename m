From: "Thesola10" <Thesola10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Use `systemd-nspawn` as OCI backend
Date: Mon, 11 Nov 2024 09:21:10 +0000
Message-ID: <177602.c2467634042@nixpkgs.nixlore.dev>
In-Reply-To: <177602@nixpkgs.nixlore.dev>
References: <177602@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/177602#issuecomment-2467634042
X-GitHub-Login: Thesola10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Alternatively, we could make a CA-derivation builder for declarative OCI images, regardless of backend.

One advantage I see is that it would make it easier for NixOS containers and OCI containers to coexist, as they would then both rely on `systemd-nspawn`
