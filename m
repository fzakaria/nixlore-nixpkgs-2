From: "siraben" <siraben@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] treewide: unzip buildInputs to nativeBuildInputs
Date: Fri, 19 Feb 2021 17:55:12 +0000
Message-ID: <112302.c782236733@nixpkgs.nixlore.dev>
In-Reply-To: <112302@nixpkgs.nixlore.dev>
References: <112302@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112302#issuecomment-782236733
X-GitHub-Login: siraben
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> @siraben I merged the makeWrapper treewide change. Give me a ping after this PR is rebased to get it merged before new merge conflicts are created.

@SuperSandro2000 Rebased and expanded to cover use of unzip in buildInputs that spans lines using
```ShellSession
$ rg -l -U -P 'buildInputs[^]]*\n*[^]]*?\bunzip'
```
