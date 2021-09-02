From: "fabaff" <fabaff@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] python3Packages.protonup: init at 0.1.4
Date: Thu, 02 Sep 2021 09:43:01 +0000
Message-ID: <135948.c911464116@nixpkgs.nixlore.dev>
In-Reply-To: <135948@nixpkgs.nixlore.dev>
References: <135948@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/135948#issuecomment-911464116
X-GitHub-Login: fabaff
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @fabaff then why is youtube-dl packaged like that? 

Because the `youtube-dl` derivation is almost 10 years old and over time only minimal adjustment were made to `youtube-dl`. `youtube-dl` is still at the original location as it was when it was introduced. Nowadays, it wouldn't be placed there or it would be using `buildPythonApplication`. 

> Is that wrong?

I wouldn't say it's wrong. It simply doesn't fit the current "common practices and standards".
