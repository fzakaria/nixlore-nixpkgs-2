From: "mmilata" <mmilata@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ORY Kratos: init at v0.6.0-alpha.1
Date: Tue, 04 May 2021 22:12:37 +0000
Message-ID: <121706.r651692563@nixpkgs.nixlore.dev>
In-Reply-To: <121706@nixpkgs.nixlore.dev>
References: <121706@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121706#pullrequestreview-651692563
X-GitHub-Login: mmilata
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking good! I've left some minor suggestions inline, also I think it's generally preferable not to override the buildPhase and instead customize it using `subPackages`/`buildFlags`/`preBuild` if possible.
