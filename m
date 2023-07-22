From: "RaitoBezarius" <RaitoBezarius@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/gitea: reconcile module requirements for forgejo
Date: Sat, 22 Jul 2023 21:30:01 +0000
Message-ID: <244866.c1646674992@nixpkgs.nixlore.dev>
In-Reply-To: <244866@nixpkgs.nixlore.dev>
References: <244866@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244866#issuecomment-1646674992
X-GitHub-Login: RaitoBezarius
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Some other things to think of in terms of this conversation overall, what would the impact of each choice when Gitea starts with LTS, would that prevent backporting LTS versions of Gitea if depending on the outcome of these discussions?

In a complete split scenario, Gitea have their own life and maintainers can do whatever they want, Forgejo maintainers will also work separately. This is just decreasing the "shared workforce" due to it not working very well in the past, see https://github.com/NixOS/nixpkgs/pull/242863 for a recent example @emilylange had to work on.
