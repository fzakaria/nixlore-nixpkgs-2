From: "sagehane" <sagehane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: shells-environment: Consider putting local bin paths last
Date: Sat, 16 Jul 2022 03:54:49 +0000
Message-ID: <157383.c1186081648@nixpkgs.nixlore.dev>
In-Reply-To: <157383@nixpkgs.nixlore.dev>
References: <157383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157383#issuecomment-1186081648
X-GitHub-Login: sagehane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
environment.shellInit = ''
  export PATH="$PATH:$HOME/.local/bin"
'';
```
Seems to work without the issues I outlined in the previous comment. Still seems far from ideal.
