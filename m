From: "lf-" <lf-@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] sapling: init at 0.1.20221118-210929-cfbb68aa
Date: Thu, 24 Nov 2022 23:24:20 +0000
Message-ID: <201798.c1326889852@nixpkgs.nixlore.dev>
In-Reply-To: <201798@nixpkgs.nixlore.dev>
References: <201798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/201798#issuecomment-1326889852
X-GitHub-Login: lf-
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've root caused the Darwin issues. They're related to the cargo config that nixpkgs puts in overriding the cargo config that sapling adds, making its rust flags get ignored. Going to write a PR. 

Update: PR written but it doesn't work at runtime so it's marked draft: #202754
