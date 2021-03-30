From: "talyz" <talyz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] discourse: Add package and NixOS module
Date: Tue, 30 Mar 2021 13:27:35 +0000
Message-ID: <116074.c810241869@nixpkgs.nixlore.dev>
In-Reply-To: <116074@nixpkgs.nixlore.dev>
References: <116074@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116074#issuecomment-810241869
X-GitHub-Login: talyz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Running the test on slow machines, one of the requests timed out. Discourse hardcodes Unicorn's request timeout to `30`, which is a reasonable default, but problematic in this case. I've now made it configurable and set it to `900` in the test.
