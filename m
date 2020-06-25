From: "arcnmx" <arcnmx@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vim_configurable: fix error of gvim when guiSupport = false
Date: Thu, 25 Jun 2020 16:32:58 +0000
Message-ID: <91150.c649677114@nixpkgs.nixlore.dev>
In-Reply-To: <91150@nixpkgs.nixlore.dev>
References: <91150@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/91150#issuecomment-649677114
X-GitHub-Login: arcnmx
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, my current use of this command is `guiSupport = "no"`, so this patch doesn't work for me as-is. The patch expects a `"false"` string and @teto mentions `false` bool. What's the canon/proper value here?

Alternatively, sidestep the issue: `[[ ! -e $out/bin/gvim ]] || patchelf`?
