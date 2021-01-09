From: "cideM" <cideM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] co-log, chronos: unmarkBroken by disabling tests for chronos
Date: Sat, 09 Jan 2021 12:32:31 +0000
Message-ID: <108780.c757142584@nixpkgs.nixlore.dev>
In-Reply-To: <108780@nixpkgs.nixlore.dev>
References: <108780@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108780#issuecomment-757142584
X-GitHub-Login: cideM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks @cdepillabout it's a bit embarrassing that I didn't check this myself 🙈 I just looked at the rest of the file and saw lots of `unmarkBroken` and just kind of went with it. A bit lazy in hindsight.

The diff is now down to removing `co-log` and `chronos` from broken packages and marking `chronos` as `dontTest`
