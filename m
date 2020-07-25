From: "pbogdan" <pbogdan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dunst: 1.4.1 -> 1.5.0
Date: Sat, 25 Jul 2020 14:51:19 +0000
Message-ID: <93731.c663864072@nixpkgs.nixlore.dev>
In-Reply-To: <93731@nixpkgs.nixlore.dev>
References: <93731@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93731#issuecomment-663864072
X-GitHub-Login: pbogdan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From the release notes:

> `dunstify` notification client is now installed by default

Do we then still need the `dunstify` flag in the expression? If so then I think the expression would need to be adjusted so it preserves the default behaviour when set to `false`.
