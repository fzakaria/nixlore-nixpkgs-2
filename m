From: "Deric-W" <Deric-W@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: lemmy
Date: Sat, 24 Jun 2023 21:25:13 +0000
Message-ID: <101777.c1605734807@nixpkgs.nixlore.dev>
In-Reply-To: <101777@nixpkgs.nixlore.dev>
References: <101777@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/101777#issuecomment-1605734807
X-GitHub-Login: Deric-W
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With the PR lemmy successfully connects to postgres but then the migrations fail with `postgres[1452]: [1452] ERROR:  permission denied: "RI_ConstraintTrigger_a_16639" is a system trigger` (probably because #236890).
