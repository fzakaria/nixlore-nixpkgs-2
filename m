From: "hesiod" <hesiod@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] geogram: init at 1.8.3
Date: Thu, 09 Mar 2023 21:01:27 +0000
Message-ID: <215728.c1462813041@nixpkgs.nixlore.dev>
In-Reply-To: <215728@nixpkgs.nixlore.dev>
References: <215728@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/215728#issuecomment-1462813041
X-GitHub-Login: hesiod
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Amended with the following changes:
* Add documentation (`doc` output)
* Improve multi output install rules (use patch instead of `postInstall`)
* Replace bundled zlib
* Update to 1.8.3 (previous version was 1.8.2)
* Add some comments regarding `cmakeFlags` entries
