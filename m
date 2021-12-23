From: "hqurve" <hqurve@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vimPlugins.vim-colorschemes have hash mismatch
Date: Thu, 23 Dec 2021 00:13:59 +0000
Message-ID: <151350.c999953629@nixpkgs.nixlore.dev>
In-Reply-To: <151350@nixpkgs.nixlore.dev>
References: <151350@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151350#issuecomment-999953629
X-GitHub-Login: hqurve
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This problem seems to no longer exist on master however it is interesting that the hash (and only the hash) has been alternating between 0kpsf6j20fgblc8vhqn7ymr52v2d1h52vc7rbxmxfwdm80nvv3g5 and 1cg8q7w0vgl73aw1b9zz0zh5vw5d2pm8pm54fhfzva4azg56f416.

Result from `git log -L7328,7338:generated.nix` on master(`f403d1f7913da888ace330636315a766cf6ac5dc`)

- 2021-05-28: (`9afcc52f0d2c29a01060050399384c7b23118c30`) the plugin was updated to 2020-05-15 and its has was 1cg8....
- 2021-05-27: (`d4de973c917d4bdc74dd2eff3ac027c03a3b3b72`) it was changed to 0kps...
- 2021-06-03: (`e317f994d2ffbeaca1bd7b1d6decf942b9c19880`) it was changed to 1cg8...
- 2021-11-12: (`af115051b8cb3fed175bdfefca0e95efe76966d2`) it was changed to 0kps...
- 2021-11-16: (`2284d771dba1b1ca96059ae9d28effe2da5a13c3`) it was changed to 1cg8...
- 2021-12-15: (`2edd8e6c73e79844714915798772c6f4b7b4a9e4`) it was changed to 0kps...
- 2021-12-18: (`5dd8c8cb1c1867a8a79bf602c978ba3ec8a4f8fc`) it was changed to 1cg8...

(this is concerning)
