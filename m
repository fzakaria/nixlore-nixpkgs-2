From: "Julow" <Julow@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] types.singleLineStr: strings that don't contain '\n'
Date: Tue, 18 Jan 2022 22:59:59 +0000
Message-ID: <155522.c1015909284@nixpkgs.nixlore.dev>
In-Reply-To: <155522@nixpkgs.nixlore.dev>
References: <155522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155522#issuecomment-1015909284
X-GitHub-Login: Julow
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just added the `\r` and re-implemented it on top of `strMatching` but keeping it defined in `types`. I'm in favor of keeping it defined because I feel it might be used in other places (everywhere that takes a `listOf str` and does `concatStringsSep "\n"`).
