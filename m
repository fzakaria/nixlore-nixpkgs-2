From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cyclonedx: init at 0.24.2
Date: Wed, 04 Jan 2023 10:05:40 +0000
Message-ID: <197689.c1370721967@nixpkgs.nixlore.dev>
In-Reply-To: <197689@nixpkgs.nixlore.dev>
References: <197689@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197689#issuecomment-1370721967
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> is there a way to get an updateScript which can help with maintaining this? not sure how to generate a new deps.nix

Added. It's strangely different from all the other dotnet update scripts (`grep -r "passthru.fetch-deps" ~/nixpkgs | cut -d ":" -f 1 | while read line ; do find $(dirname $line) -name "*.sh" ; done`) but I didn't see where those come from and this seems nice and short.
