From: "RaghavSood" <RaghavSood@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/0] treewide: change the occurrences of "name" to "pname-version"
Date: Mon, 23 Nov 2020 13:26:29 +0000
Message-ID: <104662.c732160837@nixpkgs.nixlore.dev>
In-Reply-To: <104662@nixpkgs.nixlore.dev>
References: <104662@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104662#issuecomment-732160837
X-GitHub-Login: RaghavSood
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Conversely, if the project has changed their repo name, there's usually a good chance that they are changing the project name, in which case `pname` should also be updated, and perhaps an alias added for the old one. They would generally continue to agree in that case

I'm not really sure on how often a project + repo renames vs. just renaming the repo, I can't imagine it being terribly common in either scenario - we might see one or two a month across the entire tree
