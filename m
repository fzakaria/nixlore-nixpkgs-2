From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins.vim-jsonpath: init at 2020-06-16
Date: Fri, 13 May 2022 23:20:21 +0000
Message-ID: <171582.c1126572144@nixpkgs.nixlore.dev>
In-Reply-To: <171582@nixpkgs.nixlore.dev>
References: <171582@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/171582#issuecomment-1126572144
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Well most vim plugins don't seem to bother to create/tag releases, but this one does and the update script has the option for a version so that seemed... possibly correct/more in line with how most packaging is done in nixpkgs? Sounds like that's not the case though so I've reverted that.

Also @teto I got some errors relating to `stylish-nvim`, found that `vim-plugin-names` was not updated in https://github.com/NixOS/nixpkgs/pull/172532. Was that intentional?
