From: "omasanori" <omasanori@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pari: 2.11.4 -> 2.13.0
Date: Sun, 24 Jan 2021 19:53:31 +0000
Message-ID: <102699.c766421221@nixpkgs.nixlore.dev>
In-Reply-To: <102699@nixpkgs.nixlore.dev>
References: <102699@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102699#issuecomment-766421221
X-GitHub-Login: omasanori
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I found that CyPari2 was already updated in 5595fe64535b1e96e31e307bc6a80b1ec69728d1. Thus, we need to import https://github.com/sagemath/sage/commit/794d0687ebb0e18a1c88e82c17cfb4ec8215a96e first and then we can basically merge this one in addition to a Sage patch.
