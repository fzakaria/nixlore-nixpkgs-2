From: "jbedo" <jbedo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: rPackages.arrow
Date: Sun, 02 Jul 2023 09:12:23 +0000
Message-ID: <241026.c1616503411@nixpkgs.nixlore.dev>
In-Reply-To: <241026@nixpkgs.nixlore.dev>
References: <241026@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241026#issuecomment-1616503411
X-GitHub-Login: jbedo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for noting this issue, `rPackages.arrow` is unfortunately quite sensitive to minor version changes and currently even unstable is broken due to the latest package bump of rPackages. I have bumped arrow to correct this at https://github.com/NixOS/nixpkgs/pull/241068 but it hasn't been checked properly yet.

In this case I think we should backport an update for `rPackages.arrow` as it is a fairly critical package.
