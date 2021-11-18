From: "happysalada" <happysalada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 21.11 Feature Freeze
Date: Thu, 18 Nov 2021 13:01:58 +0000
Message-ID: <140168.c972844998@nixpkgs.nixlore.dev>
In-Reply-To: <140168@nixpkgs.nixlore.dev>
References: <140168@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/140168#issuecomment-972844998
X-GitHub-Login: happysalada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

a PR that updates the bash patches https://github.com/NixOS/nixpkgs/pull/146463 . One of those is a critical malloc bug fix. I would tend to merge this to master, but thought I should ask since this will trigger quite a lot of rebuilds.
The PR itself was open a bit early and one of the mirror for the patch returns a 404, however if an evaluation is retriggered today, it should work no problem.
