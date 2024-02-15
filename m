From: "ericdallo" <ericdallo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/6] emacs: fix load-path and native-comp-eln-load-path
Date: Thu, 15 Feb 2024 19:38:59 +0000
Message-ID: <251529.c1947112664@nixpkgs.nixlore.dev>
In-Reply-To: <251529@nixpkgs.nixlore.dev>
References: <251529@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/251529#issuecomment-1947112664
X-GitHub-Login: ericdallo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jian-lin actually there are more people with the same problem in doom's discord [here](https://discord.com/channels/406534637242810369/1146434516701941821/1146434516701941821), for now I manually commented out the doom piece of code that relies on site-start since I can't rollback and try that before this PR, but thanks for the help.
