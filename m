From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] vimPlugins.edgedb-vim: init at unstable-2022-10-26
Date: Sat, 06 May 2023 14:04:27 +0000
Message-ID: <230033.c1537149373@nixpkgs.nixlore.dev>
In-Reply-To: <230033@nixpkgs.nixlore.dev>
References: <230033@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230033#issuecomment-1537149373
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```bash
pkgs/applications/editors/vim/plugins/update.py add edgedb/edgedb-vim
```

To avoid conflicts, you can remove the update commits and only keep the `vimPlugins.edgedb-vim: init at unstable-2022-10-26` commit with `git rebase -i`
