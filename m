From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] rPackages: mark packages as broken when generating package sets
Date: Fri, 24 Sep 2021 13:09:21 +0000
Message-ID: <139312.c926611964@nixpkgs.nixlore.dev>
In-Reply-To: <139312@nixpkgs.nixlore.dev>
References: <139312@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139312#issuecomment-926611964
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On an unrelated topic, I've changed the luarocks update script (similar to this one) to leverage the code used by pkgs/misc/vim-plugins/update.py . I wonder if you would be interested to do (or let anyone do) the same ? The advantage is that updater scripts provide the same CLI interface across ecosystems, with `--autocommit` capabilities, the ability to choose the input/output filename so that everyone can maintain their own overlay etc
