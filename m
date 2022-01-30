From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] sage: 9.4 -> 9.5
Date: Sun, 30 Jan 2022 22:01:02 +0000
Message-ID: <140889.c1025241641@nixpkgs.nixlore.dev>
In-Reply-To: <140889@nixpkgs.nixlore.dev>
References: <140889@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/140889#issuecomment-1025241641
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofBorg failed on aarch64 (a test from `src/sage/schemes/toric/sheaf/klyachko.py` failed), but this is an intermittent bug and it doesn't look platform-specific. It's being tracked at https://trac.sagemath.org/ticket/32773. Other than that, ofBorg seems happy with the changes.
