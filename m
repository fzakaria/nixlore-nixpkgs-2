From: "stehessel" <stehessel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] runitor: init at 0.9.2
Date: Fri, 29 Apr 2022 14:00:34 +0000
Message-ID: <170566.c1113346586@nixpkgs.nixlore.dev>
In-Reply-To: <170566@nixpkgs.nixlore.dev>
References: <170566@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170566#issuecomment-1113346586
X-GitHub-Login: stehessel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Also it looks like the passthru tests are currently failing.
> 
> `go test ./...` invocation runs unit tests that require loopback networking to bring up stub listeners to test the client behavior. IIUC, networking is entirely disabled in OfBorg runners, hence those unit tests fail.

Perhaps you should disable those specific tests? I don't think merging failing tests is a good idea, it could block the package from getting stable NixOS branches.
