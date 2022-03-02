From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Fix parsed static desktop items by allowing "true" | "false"
Date: Wed, 02 Mar 2022 07:07:17 +0000
Message-ID: <162460.c1056417735@nixpkgs.nixlore.dev>
In-Reply-To: <162460@nixpkgs.nixlore.dev>
References: <162460@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/162460#issuecomment-1056417735
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you're copying the file over as a file, `makeDesktopItem` shouldn't be involved at all. If you're including it as Nix code, you can use Nix types.
