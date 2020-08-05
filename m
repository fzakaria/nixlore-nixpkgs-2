From: "cript0nauta" <cript0nauta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add nplusone and pytest-pythonpath Python packages
Date: Wed, 05 Aug 2020 04:16:00 +0000
Message-ID: <94054.c668969949@nixpkgs.nixlore.dev>
In-Reply-To: <94054@nixpkgs.nixlore.dev>
References: <94054@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94054#issuecomment-668969949
X-GitHub-Login: cript0nauta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't fully undertand the suggestion about the commit messages. Right now, all commits are using the `<pkg-name>: <subject-line>` convention:
```
$ git log master..nplusone --reverse --oneline
95027da5267 pythonPackages.pytest-pythonpath: init at 0.7.3
9128e87de66 pythonPackages.nplusone: init at 1.0.0
5dfa72af62d pythonPackages.pytest-pythonpath: cosmetic changes
a5ac33d7b13 pythonPackages.nplusone: don't use patches
```
Did you mean I should squash 5dfa72af62d and a5ac33d7b13 into the previous commits so we only have the `init at ...` commits?
