From: "acairncross" <acairncross@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.onnx: use github source & enable many more tests
Date: Sun, 12 Feb 2023 22:41:44 +0000
Message-ID: <214990.c1427151704@nixpkgs.nixlore.dev>
In-Reply-To: <214990@nixpkgs.nixlore.dev>
References: <214990@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/214990#issuecomment-1427151704
X-GitHub-Login: acairncross
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`genericBuild` seems to get the same result (same linking error). It's just linking the gtests that fails, the rest of the library and tests still build.
