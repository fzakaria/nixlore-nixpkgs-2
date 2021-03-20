From: "grahamc" <grahamc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] ocamlPackages: recurse into all ocamlPackages sets
Date: Sat, 20 Mar 2021 14:14:16 +0000
Message-ID: <115246.c803356891@nixpkgs.nixlore.dev>
In-Reply-To: <115246@nixpkgs.nixlore.dev>
References: <115246@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115246#issuecomment-803356891
X-GitHub-Login: grahamc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

~4.04 should be removed for this one: https://www.cvedetails.com/cve/CVE-2017-9772/~ 4.04.2 seems to fix it, though I'm not sure we should keep a 4 year old version of a compiler which has had lots of more recent releases.
