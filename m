From: "FliegendeWurst" <FliegendeWurst@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `python3Packages.elegy` build failure on x86_64-linux as of `72152ff5`
Date: Thu, 31 Mar 2022 15:57:42 +0000
Message-ID: <166561.c1084782089@nixpkgs.nixlore.dev>
In-Reply-To: <166561@nixpkgs.nixlore.dev>
References: <166561@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/166561#issuecomment-1084782089
X-GitHub-Login: FliegendeWurst
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like an issue with the tests:
```
traitlets: DEBUG: msg_type: status
traitlets: DEBUG: content: {'execution_state': 'idle'}
traitlets: DEBUG: Kernel is taking too long to finish, terminating
--------------------- >> end captured logging << ---------------------

----------------------------------------------------------------------
Ran 204 tests in 133.040s

FAILED (errors=1)
```
