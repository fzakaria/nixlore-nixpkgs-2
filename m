From: "cpcloud" <cpcloud@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qsv: init at 0.112.0
Date: Tue, 29 Aug 2023 09:19:07 +0000
Message-ID: <243808.c1697072210@nixpkgs.nixlore.dev>
In-Reply-To: <243808@nixpkgs.nixlore.dev>
References: <243808@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243808#issuecomment-1697072210
X-GitHub-Login: cpcloud
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 It looks like the `x86_64-darwin` tests are failing because of a vendored cargo dependencies failure. Is it expected that those dependencies will have different hashes for different platforms?
