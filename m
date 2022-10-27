From: "mgttlinger" <mgttlinger@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] hyperfine: add runtime dependency on bash.out
Date: Thu, 27 Oct 2022 06:02:53 +0000
Message-ID: <197531.c1293035215@nixpkgs.nixlore.dev>
In-Reply-To: <197531@nixpkgs.nixlore.dev>
References: <197531@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/197531#issuecomment-1293035215
X-GitHub-Login: mgttlinger
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah I mostly mentioned this as motivation for the change as you usually don't run into these kinds of issues. What I was doing is bundling `mkShell` equivalents where _only_ the dependencies are in PATH and hence not `sh` if nothing directly depends on `bash.out`.
