From: "peterhoeg" <peterhoeg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/wrappers: ensure wrapped binaries exist
Date: Mon, 22 Mar 2021 09:03:17 +0000
Message-ID: <117188.c803891664@nixpkgs.nixlore.dev>
In-Reply-To: <117188@nixpkgs.nixlore.dev>
References: <117188@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117188#issuecomment-803891664
X-GitHub-Login: peterhoeg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still need support/special handling for binaries under `/run` as they do not exist inside the sandbox.
