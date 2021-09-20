From: "erdnaxe" <erdnaxe@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qemu: 6.0.0 -> 6.1.0
Date: Mon, 20 Sep 2021 11:15:02 +0000
Message-ID: <135877.c922835267@nixpkgs.nixlore.dev>
In-Reply-To: <135877@nixpkgs.nixlore.dev>
References: <135877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135877#issuecomment-922835267
X-GitHub-Login: erdnaxe
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From what I understand, the following should be done:
* wait for https://github.com/NixOS/nixpkgs/pull/138453 to be merged then rebase this PR on it,
* add `sigtool` as a conditional nativeBuildInput on darwin (and remove `echo "#!${stdenv.shell}" > scripts/entitlement.sh`).

Am I missing something?
