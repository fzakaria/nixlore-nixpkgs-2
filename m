From: "ambroisie" <ambroisie@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] woodpecker-{agent,cli,server}: init at 0.15.3
Date: Tue, 21 Jun 2022 14:53:14 +0000
Message-ID: <178441.c1161854806@nixpkgs.nixlore.dev>
In-Reply-To: <178441@nixpkgs.nixlore.dev>
References: <178441@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/178441#issuecomment-1161854806
X-GitHub-Login: ambroisie
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@06kellyjac I would rather not copy the `package.json` file since upstream is doing everything correctly, and it would just be one more hurdle when updating the package.

My wondering is more along the lines of why other packages that make use of `mkYarnPackage` either don't have that issue with ofborg, or if they do then why hasn't it been fixed/changed?
