From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Tests failing for paperless-ng
Date: Sun, 05 Sep 2021 20:32:55 +0000
Message-ID: <136626.c913223213@nixpkgs.nixlore.dev>
In-Reply-To: <136626@nixpkgs.nixlore.dev>
References: <136626@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136626#issuecomment-913223213
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Paperless-ng works (in praxis) fine for me if I set `doCheck = false;`

Is it possible that the test fails due to differing hardware specs (limited RAM or `/tmp` size)?
