From: "Pamplemousse" <Pamplemousse@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.topydo: Don't fail build on tests
Date: Wed, 16 Sep 2020 21:06:23 +0000
Message-ID: <98110.c693665488@nixpkgs.nixlore.dev>
In-Reply-To: <98110@nixpkgs.nixlore.dev>
References: <98110@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/98110#issuecomment-693665488
X-GitHub-Login: Pamplemousse
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@risicle: You are right, `green` seems a bit superfluous (and so seems `coverage` in that case)...
I wanted to stay close to the way upstream to do it in their CI (see [.travis.yml](https://github.com/bram85/topydo/blob/0.13/.travis.yml)).

Could not find a way to exclude the test only using `unittest` (because it's not a runner :thinking:), so I used `pytest`.
