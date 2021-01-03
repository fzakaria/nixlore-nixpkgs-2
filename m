From: "zowoq" <zowoq@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] .github/workflows/editorconfig.yml: use api for list of changed files
Date: Sun, 03 Jan 2021 00:04:25 +0000
Message-ID: <107698.c753546368@nixpkgs.nixlore.dev>
In-Reply-To: <107698@nixpkgs.nixlore.dev>
References: <107698@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107698#issuecomment-753546368
X-GitHub-Login: zowoq
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

cc @ryantm @Infinisil 

Just noticed that I'd missed a couple of comments on IRC. Switched `editorconfig` to using the API via `gh` as it can handle pagination so now we only need a shallow clone.
