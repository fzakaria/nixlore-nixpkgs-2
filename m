From: "Profpatsch" <Profpatsch@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] Tree sitter fetch all grammars
Date: Wed, 30 Dec 2020 11:00:10 +0000
Message-ID: <107514.c752416896@nixpkgs.nixlore.dev>
In-Reply-To: <107514@nixpkgs.nixlore.dev>
References: <107514@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/107514#issuecomment-752416896
X-GitHub-Login: Profpatsch
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>  my approach would have been to put a single list with the different attributes (organisation, ignore etc) but as long as it works, it's fine. Feel free to merge when ready.

We want the tree-sitter org grammars to be complete always, this is why they are handled specially, because the update script checks whether we missed a repo.
