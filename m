From: "danieldk" <danieldk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Fri, 26 Jun 2020 07:15:27 +0000
Message-ID: <91342.c650019443@nixpkgs.nixlore.dev>
In-Reply-To: <91342@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#issuecomment-650019443
X-GitHub-Login: danieldk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Added one more `substituteInPlace` to ensure that the wheel gets the correct name (`tokenizers` and not `tokenizers-python`).
