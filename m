From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pidgin: use system certificates to fix letsencrypt
Date: Wed, 27 Oct 2021 11:20:01 +0000
Message-ID: <143125.c952817338@nixpkgs.nixlore.dev>
In-Reply-To: <143125@nixpkgs.nixlore.dev>
References: <143125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/143125#issuecomment-952817338
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried /etc and it failed on build phase - pidgin builder checks for certificates presence (or even copies them).
