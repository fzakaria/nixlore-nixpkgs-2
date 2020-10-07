From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] apparmor: fix and improve the service
Date: Wed, 07 Oct 2020 13:02:54 +0000
Message-ID: <93457.c704920361@nixpkgs.nixlore.dev>
In-Reply-To: <93457@nixpkgs.nixlore.dev>
References: <93457@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93457#issuecomment-704920361
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

At a quick glance, usage of `apparmorRulesFromClosure` looks like import-from-derivation.
