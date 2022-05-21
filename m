From: "CMCDragonkai" <CMCDragonkai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Status of macOS
Date: Sat, 21 May 2022 08:22:10 +0000
Message-ID: <116341.c1133563455@nixpkgs.nixlore.dev>
In-Reply-To: <116341@nixpkgs.nixlore.dev>
References: <116341@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116341#issuecomment-1133563455
X-GitHub-Login: CMCDragonkai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be nice if there was a quick explainer of how to potentially integrate Nix into a MacOS VM that is acting as the CI runner. Mac OS runners are appearing in gitlab and github and more. However the current installer script requires `sudo`, and there's no information about how to make it completely unattended (unless I go into the script and look at the code).

> https://docs.github.com/en/actions/using-github-hosted-runners/about-github-hosted-runners#administrative-privileges-of-github-hosted-runners

> https://docs.gitlab.com/ee/ci/runners/saas/macos/environment.html
