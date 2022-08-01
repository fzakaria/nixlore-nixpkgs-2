From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] unbound: fix CVE-2022-30698 and CVE-2022-30699
Date: Mon, 01 Aug 2022 21:53:38 +0000
Message-ID: <184579.c1201761243@nixpkgs.nixlore.dev>
In-Reply-To: <184579@nixpkgs.nixlore.dev>
References: <184579@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/184579#issuecomment-1201761243
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It occurs to me that `pyunbound` inherits the `src` of `unbound` but not the patches. So it doesn't get any of the fixes we apply like this - note how this PR doesn't cause a rebuild of `pyunbound`.
