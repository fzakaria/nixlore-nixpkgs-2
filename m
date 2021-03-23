From: "koslambrou" <koslambrou@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] eddy: 1.2.1 -> 3.0
Date: Tue, 23 Mar 2021 17:08:41 +0000
Message-ID: <117175.c805075209@nixpkgs.nixlore.dev>
In-Reply-To: <117175@nixpkgs.nixlore.dev>
References: <117175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117175#issuecomment-805075209
X-GitHub-Login: koslambrou
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> That's the same error as stated in the tests' disabling. Is the `wrapQtApp` perhaps not doing its magic?

I tried adding `qt5.qtxmlpatterns` in the `propagatedBuilds` and have the same problem.
