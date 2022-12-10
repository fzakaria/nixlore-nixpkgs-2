From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: remove: gradle_5
Date: Sat, 10 Dec 2022 13:43:26 +0000
Message-ID: <205455.c1345267930@nixpkgs.nixlore.dev>
In-Reply-To: <205455@nixpkgs.nixlore.dev>
References: <205455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/205455#issuecomment-1345267930
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think we can build `openjfx15` with `gradle6` at least. I will try to bump it in #205169.

BTW, I already marked `openjfx15` as EOL in #205169, however the package is still there. So we need to remove it first before removing `gradle_5`.
