From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Nextcloud fails code integrity check
Date: Mon, 06 Feb 2023 05:23:39 +0000
Message-ID: <192400.c1418537043@nixpkgs.nixlore.dev>
In-Reply-To: <192400@nixpkgs.nixlore.dev>
References: <192400@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/192400#issuecomment-1418537043
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Why don't we modify `$out/core/signature.json`?
EDIT: Never mind, it's signed. Here's an implementation of such a modification though, for posterity: https://github.com/dotlambda/nixpkgs/tree/nextcloud-signature
