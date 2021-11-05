From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cargo-spellcheck: fix build on darwin
Date: Fri, 05 Nov 2021 23:38:26 +0000
Message-ID: <144692.c962280195@nixpkgs.nixlore.dev>
In-Reply-To: <144692@nixpkgs.nixlore.dev>
References: <144692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/144692#issuecomment-962280195
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Did anyone build it on macOS 12.0.1? I have sandboxing disabled as well

Huh... This maybe the issue. However, AFAIK, more recent macOS versions (11.0, 12.0) still have some more deep problems in nixpkgs (for example, we use a very old version of Clang and Xcode).

Still, again AFAIK, as long Hydra builds successfully you can use the binaries from the cache even if you're using a newer macOS version. Since Hydra should be using an older version of macOS, I think it is fine.
