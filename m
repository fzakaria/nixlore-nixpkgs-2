From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.typer: improve build reliability
Date: Sun, 29 Jan 2023 16:32:22 +0000
Message-ID: <207067.c1407710240@nixpkgs.nixlore.dev>
In-Reply-To: <207067@nixpkgs.nixlore.dev>
References: <207067@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207067#issuecomment-1407710240
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How about we use `pytest-rerunfailures` instead?

Then we can `--rerun 3` and `--only-rerun ExceptionClass`.
