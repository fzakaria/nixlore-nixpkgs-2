From: "drewrisinger" <drewrisinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] osqp: init at 0.6.0
Date: Fri, 24 Jul 2020 14:45:33 +0000
Message-ID: <93703.r454947031@nixpkgs.nixlore.dev>
In-Reply-To: <93703@nixpkgs.nixlore.dev>
References: <93703@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/93703#pullrequestreview-454947031
X-GitHub-Login: drewrisinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changes requested.

* [x] Diff LGTM
* [ ] Commits need squashed together (``git rebase -i master``, then change the later commits from "pick" to "squash"). Change name of "osqp: init at ..." commit to include the new version.
* [x] Builds via nix-review

Need to address which version to use. Latest tag is 0.6.0, but this uses an untagged version which might be unstable. I have a preference for using the tagged version unless a good reason is given.
