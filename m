From: "c0bw3b" <c0bw3b@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] p11-kit: 0.24.0 -> 0.24.1
Date: Mon, 24 Jan 2022 17:22:20 +0000
Message-ID: <155523.c1020348632@nixpkgs.nixlore.dev>
In-Reply-To: <155523@nixpkgs.nixlore.dev>
References: <155523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155523#issuecomment-1020348632
X-GitHub-Login: c0bw3b
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So the flatpak build failure is https://github.com/flatpak/flatpak/issues/4534 and unrelated to p11-kit.

It was introduced by PyParsing bump in #154969 and would be solved by bumping flatpak to v1.12.3 or v1.12.4 which includes a fixed `variant-schema-compiler`
