From: "pnmadelaine" <pnmadelaine@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amaranth: patch out use of deprecated jinja2 function
Date: Mon, 16 May 2022 15:34:52 +0000
Message-ID: <173053.c1127824861@nixpkgs.nixlore.dev>
In-Reply-To: <173053@nixpkgs.nixlore.dev>
References: <173053@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/173053#issuecomment-1127824861
X-GitHub-Login: pnmadelaine
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Patches as simple as this are usually done better with a `substituteInPlace` call in a `postPatch` phase - it's far less fragile.

done! thanks for the review
