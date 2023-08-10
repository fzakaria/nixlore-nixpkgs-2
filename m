From: "tjni" <tjni@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] protobufc: 1.4.1 -> unstable-2023-07-08
Date: Thu, 10 Aug 2023 19:26:56 +0000
Message-ID: <248306.c1673787771@nixpkgs.nixlore.dev>
In-Reply-To: <248306@nixpkgs.nixlore.dev>
References: <248306@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/248306#issuecomment-1673787771
X-GitHub-Login: tjni
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I do not yet understand these failures on aarch64-linux and x86_64-linux. I initially thought it might be the change to move abseil-cpp to propagatedBuildInputs, but I cherry picked the protobuf + abseil updates by themselves onto master and was not able reproduce. So it's something else, but I don't have a real Linux machine with multiple cores to try building variants. Would anyone be able to help me take a look also?
