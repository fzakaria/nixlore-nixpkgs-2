From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] buildPythonPackage: Fix after #112276
Date: Wed, 03 Mar 2021 18:30:30 +0000
Message-ID: <114999.c789959939@nixpkgs.nixlore.dev>
In-Reply-To: <114999@nixpkgs.nixlore.dev>
References: <114999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/114999#issuecomment-789959939
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

(For a future improvement) is there value for that "rump super `targetPackages`" to contain well-known attributes that should fail with an explanatory messages, e.g. using `runtimeShell`?

I don't know which other packages could be useful here.

I'm not sure what kind of explanatory message could be helpful.
