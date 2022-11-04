From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] vimPlugins: update
Date: Fri, 04 Nov 2022 16:08:11 +0000
Message-ID: <199466.c1303815673@nixpkgs.nixlore.dev>
In-Reply-To: <199466@nixpkgs.nixlore.dev>
References: <199466@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/199466#issuecomment-1303815673
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@figsoda I think you you want to add a boolean thats by default false, a check [here](https://github.com/dotlambda/nixpkgs/blob/vimplugins-update/pkgs/applications/editors/vim/plugins/update.py#L92-L93) that sets it to true and then run the nvim-treesitter update script [here](https://github.com/dotlambda/nixpkgs/blob/vimplugins-update/pkgs/applications/editors/vim/plugins/update.py#L125) if the boolean is true. 

---

Currently generating the other bump and appending it when its done.
