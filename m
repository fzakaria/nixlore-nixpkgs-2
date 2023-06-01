From: "0x4A6F" <0x4A6F@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] atuin: 14.0.1 -> 15.0.0
Date: Thu, 01 Jun 2023 20:12:10 +0000
Message-ID: <234826.c1572710480@nixpkgs.nixlore.dev>
In-Reply-To: <234826@nixpkgs.nixlore.dev>
References: <234826@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/234826#issuecomment-1572710480
X-GitHub-Login: 0x4A6F
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

[Common practice](https://nixos.org/manual/nixpkgs/stable/#chap-submitting-changes) is to use the version values from nixpkgs in your commit message ("atuin: 14.0.1 -> 15.0.0").

Thanks for updating. We should also keep the NixOS module in sync with this new setting:
`Atuin v15 ships a variable page size, defaulting to 1100. This is configurable on the server, via the page_size parameter. A smaller number of larger requests generally performs better in our testing.`.
