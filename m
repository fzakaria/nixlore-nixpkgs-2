From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx: init at 0.24.2
Date: Tue, 25 Oct 2022 16:00:20 +0000
Message-ID: <197689.c1290796478@nixpkgs.nixlore.dev>
In-Reply-To: <197689@nixpkgs.nixlore.dev>
References: <197689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197689#issuecomment-1290796478
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to get an updateScript which can help with maintaining this? not sure how to generate a new deps.nix

It's hinted at by the comment (`nix-build -A package.passthru.fetch-deps`), but I agree having a script would be good, will look into it when I find some time
