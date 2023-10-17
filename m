From: "yu-re-ka" <yu-re-ka@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] garage_0_7: drop, garage_0_9: init at 0.9.0
Date: Tue, 17 Oct 2023 01:45:57 +0000
Message-ID: <260255.c1765524109@nixpkgs.nixlore.dev>
In-Reply-To: <260255@nixpkgs.nixlore.dev>
References: <260255@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/260255#issuecomment-1765524109
X-GitHub-Login: yu-re-ka
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I disagree that this is a convention. The unversioned attribute points to a reasonable default. Not necessarily the latest version, see postgres or LLVM.
In a vacuum, garage 0.9 would be a reasonable default.

> I think it's a good idea to always have the user explicitly set the package (version) they want to run though, so I'd prefer dropping the default in the module system, and documenting it in the release notes.

Can we drop the default from the module in this PR, or postpone the "point garage to garage_0_9" to after that has been done?
