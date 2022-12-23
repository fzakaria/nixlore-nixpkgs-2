From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Fri, 23 Dec 2022 16:33:33 +0000
Message-ID: <207308.c1364101605@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#issuecomment-1364101605
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Checking the nixpkgs-review logs, seems that none of the build failures are relevant to Gradle, they seem to be due to absent external dependencies (specifically the snapdragon profiler and mathematica) or missing libs when building native C things (so unrelated to Gradle)
