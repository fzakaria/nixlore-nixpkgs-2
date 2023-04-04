From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages.cudatoolkit: use nix-built dependencies to avoid spurious failures
Date: Tue, 04 Apr 2023 16:14:13 +0000
Message-ID: <224646.c1496251243@nixpkgs.nixlore.dev>
In-Reply-To: <224646@nixpkgs.nixlore.dev>
References: <224646@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/224646#issuecomment-1496251243
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

How exactly did https://github.com/NixOS/nixpkgs/pull/178440 cause this? Looking at [the diff](https://github.com/NixOS/nixpkgs/pull/178440/files#diff-a38e6c4e8421c03dc6c2a60c9a172ceb4059048b65798e5d4a400a7a4a5720ffR125) it appears like we still have `backendStdenv` in RPATH just as before. Perhaps i'm missing something?
