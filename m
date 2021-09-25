From: "bluescreen303" <bluescreen303@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: azure-functions-core-tools unable to interface with azure
Date: Sat, 25 Sep 2021 17:43:44 +0000
Message-ID: <139102.c927157657@nixpkgs.nixlore.dev>
In-Reply-To: <139102@nixpkgs.nixlore.dev>
References: <139102@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139102#issuecomment-927157657
X-GitHub-Login: bluescreen303
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ah, there's one more route for a fix: ask upstream to not hardcode `/bin/bash`. Or when they do not specifically need bash, change the hardcoding to `/bin/sh`. In that case we would just need to wait for upstream to build a new version and include that in nixpkgs.
