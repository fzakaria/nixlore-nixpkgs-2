From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] inkscape/textext: init at 1.8.1
Date: Sat, 16 Apr 2022 10:43:51 +0000
Message-ID: <121711.c1100635126@nixpkgs.nixlore.dev>
In-Reply-To: <121711@nixpkgs.nixlore.dev>
References: <121711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121711#issuecomment-1100635126
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Just tried rebasing this and the issue with hardcoded paths happens even without opening any files – if the path in settings (`~/.config/inkscape/extensions/textext/config.json`) is GC’d, the extension will complain:
> 
> ```
> Command /nix/store/cyw4szxxaibdd3jayjf5r18cagjm4kb2-texlive-combined-basic-2021.20210408/bin/lualatex tmp.tex -interaction=nonstopmode -halt-on-error failed: [Errno 2] No such file or directory: '/nix/store/cyw4szxxaibdd3jayjf5r18cagjm4kb2-texlive-combined-basic-2021.20210408/bin/lualatex'
> ```

I could reproduce this problem on textext 1.4.0, but then I updated this PR to 1.8.1 and now I don't see it anymore \o/
