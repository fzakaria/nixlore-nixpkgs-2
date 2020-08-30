From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] matrix-appservice-irc: init at 0.20.1
Date: Sun, 30 Aug 2020 06:55:52 +0000
Message-ID: <95854.c683384304@nixpkgs.nixlore.dev>
In-Reply-To: <95854@nixpkgs.nixlore.dev>
References: <95854@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/95854#issuecomment-683384304
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

to be honest, I'm not the biggest fan of these massive node diffs, it's 1000's of lines in the source repo, and it's a significant runtime closure which can't be shared with other node programs. However, I'm not aware of a better paradigm 

```
$ nix path-info -Sh /nix/store/ygcgxc3yssh6p7wp828dz7d52xbikkwi-node_matrix-appservice-irc-0.20.1
/nix/store/ygcgxc3yssh6p7wp828dz7d52xbikkwi-node_matrix-appservice-irc-0.20.1	 740.4M
$ nix path-info -Sh /nix/store/l8b8x54kbx8gadz1wb3ffh89ppwlxav3-node-sources
/nix/store/l8b8x54kbx8gadz1wb3ffh89ppwlxav3-node-sources	 263.9M
```
