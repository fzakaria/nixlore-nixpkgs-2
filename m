From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Sat, 20 Nov 2021 02:30:45 +0000
Message-ID: <146608.c974578529@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-974578529
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I didn't think `pre-commit` used or required Docker, though. Where do you see that?
> 
> https://github.com/koalaman/shellcheck-precommit/blob/master/.pre-commit-hooks.yaml I suppose

Oh. I'll just change it to use `language: system` in that case. The pre-commit configuration is a bit unintuitive, but that just means it'll call the command in the `entry` value. This means the user has to install ShellCheck themselves to run the tests.

Update: Fixed. Thanks for the heads up @SuperSandro2000 and the details @mohe2015!
