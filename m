From: "infinisil" <infinisil@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Make formats work with `buildDocsInSandbox`
Date: Tue, 05 Sep 2023 10:14:05 +0000
Message-ID: <253402.c1706336800@nixpkgs.nixlore.dev>
In-Reply-To: <253402@nixpkgs.nixlore.dev>
References: <253402@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/253402#issuecomment-1706336800
X-GitHub-Login: infinisil
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not 100% understanding the problem, but I believe this shouldn't be necessary, because the docs module can stub out `pkgs` exactly how it needs to, including changing `pkgs.formats` to whatever it needs to evaluate.
