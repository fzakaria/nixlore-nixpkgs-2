From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Build gcc parallel and reproducible
Date: Thu, 13 Jul 2023 05:18:23 +0000
Message-ID: <237577.c1633562175@nixpkgs.nixlore.dev>
In-Reply-To: <237577@nixpkgs.nixlore.dev>
References: <237577@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/237577#issuecomment-1633562175
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is basically a revert of #229898, which made it into 23.05, but this didn't.  We should backport this because right now anybody who tries to build 23.05 themselves from source is in for an agonizingly-long single-cpu wait...
