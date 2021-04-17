From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dockerTools: add support for ARM variants
Date: Sat, 17 Apr 2021 07:20:08 +0000
Message-ID: <119683.r638205813@nixpkgs.nixlore.dev>
In-Reply-To: <119683@nixpkgs.nixlore.dev>
References: <119683@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119683#pullrequestreview-638205813
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This doesn't add support to `buildLayeredImage`.
Please extract `baseJson` into a let binding so it can be reused between the two.
