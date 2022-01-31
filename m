From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: mat2: nautilus-plugin not working
Date: Mon, 31 Jan 2022 12:02:35 +0000
Message-ID: <157514.c1025666597@nixpkgs.nixlore.dev>
In-Reply-To: <157514@nixpkgs.nixlore.dev>
References: <157514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157514#issuecomment-1025666597
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Look at the top of `bin/..mat2-wrapped-wrapped`. You will need something like that in `share/nautilus-python/extensions/mat2.py` to find dependencies.
