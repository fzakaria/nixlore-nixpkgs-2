From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] (unbreak) julia: use system blas only when not darwin
Date: Sun, 28 Mar 2021 17:06:27 +0000
Message-ID: <117874.c808925640@nixpkgs.nixlore.dev>
In-Reply-To: <117874@nixpkgs.nixlore.dev>
References: <117874@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117874#issuecomment-808925640
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It sounds like on Darwin there it won't work with system BLAS, and elsewhere system BLAS is fine so why rebuild.
