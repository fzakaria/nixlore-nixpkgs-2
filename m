From: "LeSuisse" <LeSuisse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] [22.05] cosign: 1.8.0 -> 1.12.0
Date: Mon, 19 Sep 2022 13:11:12 +0000
Message-ID: <191885.c1251000649@nixpkgs.nixlore.dev>
In-Reply-To: <191885@nixpkgs.nixlore.dev>
References: <191885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191885#issuecomment-1251000649
X-GitHub-Login: LeSuisse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> How critical is using go 1.18?

The package cannot be built without it because it has dependencies requiring Go 1.18. Since they have bumped to Go 1.18 (https://github.com/sigstore/cosign/pull/2059) the number of deps requiring it has increased so trying to make it build with Go 1.17 will not be easy.
