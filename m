From: "wegank" <wegank@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] erlang: Add escript to $PATH
Date: Thu, 08 Dec 2022 02:04:10 +0000
Message-ID: <204954.c1341871424@nixpkgs.nixlore.dev>
In-Reply-To: <204954@nixpkgs.nixlore.dev>
References: <204954@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/204954#issuecomment-1341871424
X-GitHub-Login: wegank
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On macOS, we already have `escript` linked in `$out/bin`, so the extra command causes build failures. Created #205084 to partially revert on darwin.
