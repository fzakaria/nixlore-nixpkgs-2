From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonImportsCheckPhase: run {pre,post}PythonImportsCheck
Date: Sun, 25 Apr 2021 15:37:57 +0000
Message-ID: <120300.c826343993@nixpkgs.nixlore.dev>
In-Reply-To: <120300@nixpkgs.nixlore.dev>
References: <120300@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/120300#issuecomment-826343993
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Honestly, I think having to have a write-able home just to import a module is just bad design. I'm not really familiar with the package in question, but just doing something like `import scancode` should not cause file IO in my $HOME dir. I can understand `import scancode; scancode.doSomething()`, but there I have an expectation that a function/method may have side effects.
