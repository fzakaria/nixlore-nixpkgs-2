From: "notmysegv" <notmysegv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Sat, 19 Nov 2022 02:01:30 +0000
Message-ID: <201798.c1320747622@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1320747622
X-GitHub-Login: notmysegv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Did some personal testing here's everything that I've tested that works:

- Initialising a repository (`sl init <path>`)
- Cloning from Git (`sl clone --git <url>`)
- Smart log (`sl sl`)
- Interactive smart log (`sl web`)
  - This one needed `nodejs` in PATH so I temporarily installed it using `nix profile install nixpkgs#nodejs`
- Pulling and pushing (`sl pull`/`sl push`)

Safe to say, I believe this works :stuck_out_tongue:
