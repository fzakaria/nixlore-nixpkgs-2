From: "raphaelr" <raphaelr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/tests/networking: fix evaluation
Date: Sun, 29 Jan 2023 13:33:45 +0000
Message-ID: <213371.c1407665152@nixpkgs.nixlore.dev>
In-Reply-To: <213371@nixpkgs.nixlore.dev>
References: <213371@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/213371#issuecomment-1407665152
X-GitHub-Login: raphaelr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Maybe test cases that only apply to networkd should get their own attrset instead of them all being in `testCases`? Then we would not need this dummy test for scripted networking.
