From: "hazel-ocean" <hazel-ocean@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: awscli2 build fails on nixpkgs-unstable on Darwin
Date: Fri, 25 Jun 2021 18:33:49 +0000
Message-ID: <127982.c868757846@nixpkgs.nixlore.dev>
In-Reply-To: <127982@nixpkgs.nixlore.dev>
References: <127982@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127982#issuecomment-868757846
X-GitHub-Login: hazel-ocean
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ran into this issue as well. There must be a way to disable tests as a temporary workaround (living life dangerously, I know), but I don't know how to do that exactly with an override. `awscli2.override { doCheck = false; }` doesn't work as its using `buildPythonApplication`.
