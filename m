From: "jlesquembre" <jlesquembre@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] babashka: use upstream version of Clojure tools
Date: Thu, 12 Oct 2023 16:24:20 +0000
Message-ID: <257473.c1759953842@nixpkgs.nixlore.dev>
In-Reply-To: <257473@nixpkgs.nixlore.dev>
References: <257473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257473#issuecomment-1759953842
X-GitHub-Login: jlesquembre
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@DerGuteMoritz the `updateScript` is run automatically by https://github.com/r-ryantm bot:
- Docs: https://ryantm.github.io/nixpkgs-update/
- Logs: https://r.ryantm.com/log/

As far as I know, it's executed in a best-effort basis, meaning that sometimes you have to wait longer. As far as I remember, usually updates packages 2-3 days after a release, but sometimes I had to wait for a week, or even a bit longer.
