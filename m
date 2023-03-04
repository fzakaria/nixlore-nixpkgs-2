From: "xgroleau" <xgroleau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: github-runner: file not found when using `workDir` and relative path
Date: Sat, 04 Mar 2023 21:03:35 +0000
Message-ID: <219080.c1454874760@nixpkgs.nixlore.dev>
In-Reply-To: <219080@nixpkgs.nixlore.dev>
References: <219080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/219080#issuecomment-1454874760
X-GitHub-Login: xgroleau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just realized there is the `serviceOverrides` option, I totally missed it sorry. Disabling dynamic users will probably fix this.
