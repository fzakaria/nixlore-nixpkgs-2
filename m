From: "gador" <gador@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] wireshark: 3.6.5 -> 4.0.1
Date: Sat, 29 Oct 2022 18:58:16 +0000
Message-ID: <198120.c1295937474@nixpkgs.nixlore.dev>
In-Reply-To: <198120@nixpkgs.nixlore.dev>
References: <198120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198120#issuecomment-1295937474
X-GitHub-Login: gador
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

maybe we should add an override to `pyshark` to use the supported `wireshark` version and add a comment and a link to your PR? This way we could update the `wireshark` nixpkgs-wide and `pyshark` would continue to work and can use the new version when upstream supports it.
