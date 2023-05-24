From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: flyctl hangs on startup when run under github-runner
Date: Wed, 24 May 2023 20:10:35 +0000
Message-ID: <233821.c1561864802@nixpkgs.nixlore.dev>
In-Reply-To: <233821@nixpkgs.nixlore.dev>
References: <233821@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/233821#issuecomment-1561864802
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Since plain systemd-run works, that means it's likely not the environment itself / app but some specific unit options that break it. Have you tried commenting out every single protect setting / restriction from your runner service and reenabling one by one?

Also, a basic question, but have you got anything relevant in the journal?
