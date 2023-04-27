From: "emilylange" <emilylange@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] dart-sass-embedded: init at 1.62.1
Date: Thu, 27 Apr 2023 06:22:18 +0000
Message-ID: <227286.r1403265750@nixpkgs.nixlore.dev>
In-Reply-To: <227286@nixpkgs.nixlore.dev>
References: <227286@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/227286#pullrequestreview-1403265750
X-GitHub-Login: emilylange
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Coming from #228426.
Discourse new beta depends on this now.

Removing `system` should fix `ofborg-eval` and `ofborg-eval-package-list-no-aliases` I think.

~~Also, I might look into how this could be built from source instead, if you don't mind :)~~
Oops, nvm, dart projects can't be built from source in nixpkgs yet.

Edit: Didn't mean to comment this mid-sentence. I slipped on `crtl` + `return` again :<
