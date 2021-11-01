From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] crc32c: 1.1.0 -> 1.1.2
Date: Mon, 01 Nov 2021 12:59:03 +0000
Message-ID: <143839.c956210509@nixpkgs.nixlore.dev>
In-Reply-To: <143839@nixpkgs.nixlore.dev>
References: <143839@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143839#issuecomment-956210509
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The tests should be fully enabled in the `installCheckPhase`, it's just that when tests are enabled the library builds and install gtest libraries which causes issues if dependents are using the nixpkgs version of gtest since the `crc32c` version would get picked up first in some cases.
