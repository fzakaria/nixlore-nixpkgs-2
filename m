From: "fabianhjr" <fabianhjr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pijul: 0.12.0 -> 1.0.0-alpha
Date: Mon, 09 Nov 2020 18:03:12 +0000
Message-ID: <102968.r526514630@nixpkgs.nixlore.dev>
In-Reply-To: <102968@nixpkgs.nixlore.dev>
References: <102968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/102968#pullrequestreview-526514630
X-GitHub-Login: fabianhjr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It might be best to leave the import of darwin specific libraries as it was implemented on this expression.

(Requiring darwin and getting the specific libraries from darwin)
