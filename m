From: "newAM" <newAM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/github-runner: add workDir option
Date: Wed, 14 Dec 2022 20:32:09 +0000
Message-ID: <205526.c1352122731@nixpkgs.nixlore.dev>
In-Reply-To: <205526@nixpkgs.nixlore.dev>
References: <205526@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/205526#issuecomment-1352122731
X-GitHub-Login: newAM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I think my preferred implementation would introduce a new module option `workingDirectory` which defaults to using `RuntimeDirectory=` but accepts an arbitrary, user-defined directory

Done, but I named the option name `workDir` instead:

* `work` instead of `working` to match the runner terminology
* `Dir` instead of `Directory` to match other NixOS options

> which we'd purge after/before every run.

This part I did not do, I am a little foggy on the intent here.  What start/stop script should this be part of?
