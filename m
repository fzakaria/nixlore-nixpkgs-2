From: "jb55" <jb55@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] datefmt: init at 0.2.1
Date: Tue, 07 Dec 2021 18:42:34 +0000
Message-ID: <148822.c988177692@nixpkgs.nixlore.dev>
In-Reply-To: <148822@nixpkgs.nixlore.dev>
References: <148822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148822#issuecomment-988177692
X-GitHub-Login: jb55
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Tue, Dec 07, 2021 at 04:58:43AM -0800, 0x4A6F wrote:
***@***.*** approved this pull request.
>You could add `testVersion` (implemented in pkgs/build-support/trivial-builders.nix) with `datefmt, testVersion` in scope:
>```
>passthru.tests = testVersion { package = datefmt; };
>```

what does this do?
