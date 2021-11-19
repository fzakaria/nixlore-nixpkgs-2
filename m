From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] root: Add ShellCheck pre-commit configuration
Date: Fri, 19 Nov 2021 12:44:38 +0000
Message-ID: <146608.c974040931@nixpkgs.nixlore.dev>
In-Reply-To: <146608@nixpkgs.nixlore.dev>
References: <146608@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/146608#issuecomment-974040931
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Using docker to lint your shell files is overkill. There are way simpler possibilities for probably most editors. I personally use shellcheck linting in vim and vscode through a plugin and extension. This also does not solve the problem that the end user still needs to install something, namely docker. I'd rather would like to see a shell.nix or a CI action instead of this.
