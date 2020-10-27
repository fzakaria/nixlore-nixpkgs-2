From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Include python39.pkgs in hydra jobsets
Date: Tue, 27 Oct 2020 17:52:05 +0000
Message-ID: <100382.c717416937@nixpkgs.nixlore.dev>
In-Reply-To: <100382@nixpkgs.nixlore.dev>
References: <100382@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100382#issuecomment-717416937
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I tried taking a stab at this on staging.

flake8 supports 3.9 on master, but they haven't cut a release yet
https://github.com/PyCQA/astroid/issues/845 is causing pylint to fail
