From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] jupyter extensions
Date: Wed, 19 Jul 2023 09:16:04 +0000
Message-ID: <243220.c1641728241@nixpkgs.nixlore.dev>
In-Reply-To: <243220@nixpkgs.nixlore.dev>
References: <243220@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/243220#issuecomment-1641728241
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Then the tests are probably not included in the pypi download. Just fetch from github. If packages have no tests we likely won't notice when they break in a more subtle way because of dependency updates. All the packages that have tests upstream should run them if possible.
