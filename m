From: "ivankovnatsky" <ivankovnatsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] git-credential-1password: init at 1.0.0
Date: Mon, 20 Dec 2021 17:02:36 +0000
Message-ID: <151434.c998108828@nixpkgs.nixlore.dev>
In-Reply-To: <151434@nixpkgs.nixlore.dev>
References: <151434@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/151434#issuecomment-998108828
X-GitHub-Login: ivankovnatsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

command output
```
[nix-shell:~/.cache/nixpkgs-review/pr-151434-1]$ git-credential-1password
This command stores credentials inside 1password for use by future Git programs.

You probably don't want to invoke this command directly; it is meant to be used
as as credential helper by other parts of Git.

Usage:
  git-credential-1password [operation] [flags]
  git-credential-1password [command]

Examples:
The point of this helper is to reduce the number of time you must type your
username and password and to sync your credentials across multiple systems.
For example:

$ git config credential.helper !git-credential-1password
$ git push http://example.com/repo.git
Enter your 1password master password: <type your master password>
[your credentials are used automatically]

Available Commands:
  erase       Remove a matching credential, if any, from the helper’s storage
  get         Return a matching credential, if any exists
  help        Help about any command
  store       Store the credential

Flags:
  -a, --account string   the shorthand of the 1password account you want to use (default "my")
  -c, --cache uint       enable the master password cache and configure the timeout
  -h, --help             help for git-credential-1password
  -v, --version          version for git-credential-1password

Use "git-credential-1password [command] --help" for more information about a command.

[nix-shell:~/.cache/nixpkgs-review/pr-151434-1]$
```
