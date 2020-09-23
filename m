From: "samuelgrf" <samuelgrf@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [20.09] plasma5: printer dialog not working
Date: Wed, 23 Sep 2020 14:29:57 +0000
Message-ID: <98536.c697448103@nixpkgs.nixlore.dev>
In-Reply-To: <98536@nixpkgs.nixlore.dev>
References: <98536@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/98536#issuecomment-697448103
X-GitHub-Login: samuelgrf
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran git bisect on nixpkgs, the culprit is ce4eb0b79b3b8e830d40345fb6457fac6ca9a9ec (plasma5: pin to qt512) from https://github.com/NixOS/nixpkgs/pull/97524.
