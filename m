From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_error:_Package_=E2=80=98libgit2-0.27.10=E2=80=99_is_marked_?= =?utf-8?q?as_insecure,_refusing_to_evaluate?=
Date: Sat, 05 Jun 2021 22:31:39 +0000
Message-ID: <125822.c855304569@nixpkgs.nixlore.dev>
In-Reply-To: <125822@nixpkgs.nixlore.dev>
References: <125822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/125822#issuecomment-855304569
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This sucks, but unfortunately I'm not sure if there's a quick fix for us. I would suggest using the more recent `julia_16-bin` package. `julia` itself points to an outdated (but LTS) version of julia right now.
