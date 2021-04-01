From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/19] kakoune: find plugins with GitHub's search API
Date: Thu, 01 Apr 2021 00:16:56 +0000
Message-ID: <118109.c811548976@nixpkgs.nixlore.dev>
In-Reply-To: <118109@nixpkgs.nixlore.dev>
References: <118109@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/118109#issuecomment-811548976
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

It would be fairly easy to mistag a repo for malicious purposes. In that case, I would trust the PR review process to keep malicious code from actually getting committed to nixpkgs. This is one of the reasons I modified the script as an optional argument rather than by default.

With that said, I doubt a malicious repo would stay live for very long without someone reporting it to GitHub directly. Additionally, kakoune relies on this behavior to recommend plugins to their users. I would say, if it is safe enough for upstream, it should be safe enough for us. Especially since after first usage, the search bit will only return 1 or 2 new plugins on subsequent updates.

Also, @flakebi I just ran a force push with your recommendations added.
