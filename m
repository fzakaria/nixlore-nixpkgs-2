From: "dotlambda" <dotlambda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] pythonPackages: migrate away from ffmpeg_3
Date: Fri, 30 Apr 2021 11:30:52 +0000
Message-ID: <121257.c830031175@nixpkgs.nixlore.dev>
In-Reply-To: <121257@nixpkgs.nixlore.dev>
References: <121257@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121257#issuecomment-830031175
X-GitHub-Login: dotlambda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> pkg_resources should be easily fixable by adding a setuptools to propagatedBuildInputs.

Upstream was last updated in 2017. Why keep a zombie?
Also seems to be broken anyway: https://github.com/cykl/infoqscraper/issues/29
