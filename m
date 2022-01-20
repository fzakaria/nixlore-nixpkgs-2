From: "bachp" <bachp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] gitlab-runner: 14.6.0 -> 14.7.0
Date: Thu, 20 Jan 2022 09:08:14 +0000
Message-ID: <155813.c1017259267@nixpkgs.nixlore.dev>
In-Reply-To: <155813@nixpkgs.nixlore.dev>
References: <155813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/155813#issuecomment-1017259267
X-GitHub-Login: bachp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@max-wittig just remove the `./0001-gitlab-runner-don-t-checked-for-fixed-runtime.patch` patch completely. The hack was [remove upstream](https://gitlab.com/gitlab-org/gitlab-runner/-/commit/99f7b8063024357389f07f1e977d280ec35195e1).
