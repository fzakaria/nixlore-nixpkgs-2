From: "kjeremy" <kjeremy@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.05: gitlab-runner is out of date with gitlab version
Date: Thu, 28 Oct 2021 16:16:59 +0000
Message-ID: <143170.c953998495@nixpkgs.nixlore.dev>
In-Reply-To: <143170@nixpkgs.nixlore.dev>
References: <143170@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/143170#issuecomment-953998495
X-GitHub-Login: kjeremy
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Security makes sense but to take advantage of some of the newer CI features with each release of gitlab the `gitlab-runner` package does need to be updated alongside with it. It would be odd to try to use a new advertised feature in gitlab and not be able to because the runner is out of date.

That said there are security fixes for `gitlab-runner` that have been released since 13.12.0: https://gitlab.com/gitlab-org/gitlab-runner/blob/main/CHANGELOG.md so if security is the main concern the package should still be updated.
