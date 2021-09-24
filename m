From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] plasma-workspace: fix app_id by moving bin/.plasmashell-wrapped to
Date: Fri, 24 Sep 2021 02:31:36 +0000
Message-ID: <139213.c926296606@nixpkgs.nixlore.dev>
In-Reply-To: <139213@nixpkgs.nixlore.dev>
References: <139213@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139213#issuecomment-926296606
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have discovered a better/simpler solution which is to just change the `-` in `-wrapped` to a `.`
