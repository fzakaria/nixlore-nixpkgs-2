From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] flit: disable tests for PEP 668
Date: Mon, 08 May 2023 15:26:16 +0000
Message-ID: <230706.r1417021731@nixpkgs.nixlore.dev>
In-Reply-To: <230706@nixpkgs.nixlore.dev>
References: <230706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230706#pullrequestreview-1417021731
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Approved.

This does make me wonder. When someone makes a `mkShell` with a interpreter and pip, can they still create a venv and use pip inside that without encountering this issue? If I am correct it only checks this file when it is not in a venv so it should work. Did you happen to check?

Reviewed-by: FRidh <FRidh@users.noreply.github.com>
