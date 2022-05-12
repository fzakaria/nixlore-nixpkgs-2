From: "takeda" <takeda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] salt: 3004.1 - bugfixes
Date: Thu, 12 May 2022 15:55:46 +0000
Message-ID: <172129.c1125164214@nixpkgs.nixlore.dev>
In-Reply-To: <172129@nixpkgs.nixlore.dev>
References: <172129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172129#issuecomment-1125164214
X-GitHub-Login: takeda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mweinelt all the patches (except TCP transport bug one as they still talk about it) are upstream, but in a version that's not released.

Salt has a really bad release process and every version fixes bugs and introduced bunch of new ones. The TCP transport bug for example was introduced in CVE fix version. It's ridiculous.
