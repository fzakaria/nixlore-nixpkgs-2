From: "Vilsol" <Vilsol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] maintainers: add vilsol, telepresence2: 2.6.4 -> 2.15.1
Date: Mon, 11 Sep 2023 16:14:14 +0000
Message-ID: <254561.c1714194762@nixpkgs.nixlore.dev>
In-Reply-To: <254561@nixpkgs.nixlore.dev>
References: <254561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/254561#issuecomment-1714194762
X-GitHub-Login: Vilsol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@mausch The version 2.7.0 introduced the first build breaking change by removing the `package_embedded_chart` step, so we can't even upgrade a single minor version: [telepresenceio/telepresence@`v2.6.4...v2.7.0`#diff-f2c25f12f7](https://github.com/telepresenceio/telepresence/compare/v2.6.4...v2.7.0#diff-f2c25f12f7c3fa005a5f8f6211a3b61e15d9d014dd80d966e21c43ee9985768d)

I will attempt to make the package build from source.
