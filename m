From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tokenizers: init at 0.8.0
Date: Thu, 02 Jul 2020 15:08:05 +0000
Message-ID: <91342.r441768694@nixpkgs.nixlore.dev>
In-Reply-To: <91342@nixpkgs.nixlore.dev>
References: <91342@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91342#pullrequestreview-441768694
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

Looks good to me. You may want to use `buildRustPackage` to build the wheel, and then pass that wheel to `buildPythonPackage`, but there is no need for that.
