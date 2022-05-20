From: "andersk" <andersk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pre-commit pygrep hooks fail: Error while finding module specification for 'pre_commit.languages.pygrep'
Date: Fri, 20 May 2022 05:21:31 +0000
Message-ID: <173707.c1132484840@nixpkgs.nixlore.dev>
In-Reply-To: <173707@nixpkgs.nixlore.dev>
References: <173707@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173707#issuecomment-1132484840
X-GitHub-Login: andersk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

A workaround is to use the `pre-commit` binary from `(python3.withPackages (_: [ pre-commit ]))` instead.
