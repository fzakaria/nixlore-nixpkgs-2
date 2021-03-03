From: "bobrik" <bobrik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] libosmpbf: 1.3.3 -> 1.5.0
Date: Wed, 03 Mar 2021 16:26:56 +0000
Message-ID: <110067.c789844335@nixpkgs.nixlore.dev>
In-Reply-To: <110067@nixpkgs.nixlore.dev>
References: <110067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110067#issuecomment-789844335
X-GitHub-Login: bobrik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The idea is to run cmake from repo root and install the whole thing (including the binary), not from `src`.

That way it works just fine.
