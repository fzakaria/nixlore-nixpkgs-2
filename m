From: "ameertaweel" <ameertaweel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: tmuxPlugins.vim-tmux-navigator: Broken On NixOS
Date: Fri, 04 Feb 2022 18:20:36 +0000
Message-ID: <158146.c1030237749@nixpkgs.nixlore.dev>
In-Reply-To: <158146@nixpkgs.nixlore.dev>
References: <158146@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/158146#issuecomment-1030237749
X-GitHub-Login: ameertaweel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I forked the original plugin and applied the fix [here](https://github.com/AmeerTaweel/vim-tmux-navigator). I tested it and it works (as expected since other users reported that this fix works perfectly). We can replace the original plugin in Nixpkgs with this one, and I can maintain it to make sure it's following the original one. The plugin is not under active development anyway (last commit 4 months ago), so maintaining it will not be a hard task, even for a new NixOS user like me.
