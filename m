From: "korthout" <korthout@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] Add backporting action
Date: Tue, 25 May 2021 15:43:51 +0000
Message-ID: <124273.c847982857@nixpkgs.nixlore.dev>
In-Reply-To: <124273@nixpkgs.nixlore.dev>
References: <124273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124273#issuecomment-847982857
X-GitHub-Login: korthout
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@domenkozar It seems the action does not have permissions to push to your repo

>/usr/bin/git push --set-upstream origin backport-124385-to-release-21.05
>remote: Permission to NixOS/nixpkgs.git denied to github-actions[bot].
>fatal: unable to access 'https://github.com/NixOS/nixpkgs/': The requested URL returned error: 403

The action also does not have permissions to comment or open pull requests:
>Create comment: The process '/usr/bin/git' failed with exit code 128
>Resource not accessible by integration
>Error: Resource not accessible by integration
