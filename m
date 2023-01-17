From: "utybo" <utybo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] gradle: use gradle properties instead of wrapper
Date: Tue, 17 Jan 2023 10:39:42 +0000
Message-ID: <207308.c1385194333@nixpkgs.nixlore.dev>
In-Reply-To: <207308@nixpkgs.nixlore.dev>
References: <207308@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207308#issuecomment-1385194333
X-GitHub-Login: utybo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Tests seem to fail on Darwin:
> 
> * https://github.com/NixOS/nixpkgs/pull/207308/checks?check_run_id=10620478181
> * https://github.com/NixOS/nixpkgs/pull/207308/checks?check_run_id=10621429760
> 
> Any ideas on how to fix that, or disable the tests?

There are repoprts elsewhere (like here for example: https://github.com/redhat-developer/vscode-java/issues/756). This may be because, on macOS, the GRADLE_HOME environment variable gets screwed up for whatever reason. I'll try to fix it, but as I don't have a Mac, I'll have to rely on CI results :/
