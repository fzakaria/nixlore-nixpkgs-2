From: "leungbk" <leungbk@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [22.05] emacs: use withPgtk option more
Date: Tue, 06 Sep 2022 02:20:50 +0000
Message-ID: <189939.c1237588513@nixpkgs.nixlore.dev>
In-Reply-To: <189939@nixpkgs.nixlore.dev>
References: <189939@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189939#issuecomment-1237588513
X-GitHub-Login: leungbk
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I don't understand why this is causing Darwin rebuilds? Any ideas?

Since `withGTK3` defaults to true on this branch, I'm guessing it's this line:

https://github.com/leungbk/nixpkgs/blob/43354079bcf9f9aef863cc1c23d70eaca11db3fa/pkgs/applications/editors/emacs/generic.nix#L139

edit: no wait, that wouldn't explain why Darwin rebuilds were triggered on the PR targeting `master` though...
