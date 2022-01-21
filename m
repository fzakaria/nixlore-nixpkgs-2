From: "flokli" <flokli@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] systemd v250
Date: Fri, 21 Jan 2022 15:24:11 +0000
Message-ID: <150491.c1018607690@nixpkgs.nixlore.dev>
In-Reply-To: <150491@nixpkgs.nixlore.dev>
References: <150491@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150491#issuecomment-1018607690
X-GitHub-Login: flokli
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@NickCao see above, this needs to be updated to the latest 250.x point release, and tested again.

With @andir dropping this effort, there needs to be someone else taking this over, reviewing the upstream change since `v250` and properly making sure there's no new regressions.

Running all these VM tests in a jobset is also pretty hefty on compute requirements.
