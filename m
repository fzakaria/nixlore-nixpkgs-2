From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/14] python3Packages: fix vulnerabilities or mark insecure
Date: Tue, 21 Jun 2022 22:28:59 +0000
Message-ID: <178394.c1162426857@nixpkgs.nixlore.dev>
In-Reply-To: <178394@nixpkgs.nixlore.dev>
References: <178394@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178394#issuecomment-1162426857
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The [bottle upgrade](https://github.com/NixOS/nixpkgs/pull/178506) was the only one causing a lot of rebuilds, e.g. because urllib3 transitively depends on it.
