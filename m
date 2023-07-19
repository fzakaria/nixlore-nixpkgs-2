From: "GaetanLepage" <GaetanLepage@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Wed, 19 Jul 2023 09:19:48 +0000
Message-ID: <243220.c1641733951@nixpkgs.nixlore.dev>
In-Reply-To: <243220@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#issuecomment-1641733951
X-GitHub-Login: GaetanLepage
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Then the tests are probably not included in the pypi download. Just fetch from github. If packages have no tests we likely won't notice when they break in a more subtle way because of dependency updates. All the packages that have tests upstream should run them if possible.

I see, thanks for the clarification.
However in this case, we are using `fetchFromGitHub` and not `fetchPypi`.
Do you want have a change in mind for those specific packages ?
