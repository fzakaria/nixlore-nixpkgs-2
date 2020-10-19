From: "pickfire" <pickfire@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gtk+: refactor name
Date: Mon, 19 Oct 2020 13:52:49 +0000
Message-ID: <100947.c712171798@nixpkgs.nixlore.dev>
In-Reply-To: <100947@nixpkgs.nixlore.dev>
References: <100947@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100947#issuecomment-712171798
X-GitHub-Login: pickfire
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

But why should it rebuild? Isn't `name` the same as `pname-version`? I look at `passthru` but doesn't this means that we need to duplicate the stuff like `pname` and `version` twice?
