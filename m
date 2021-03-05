From: "Ericson2314" <Ericson2314@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] Add response file support when compiling with clang
Date: Fri, 05 Mar 2021 21:03:52 +0000
Message-ID: <112449.c791690829@nixpkgs.nixlore.dev>
In-Reply-To: <112449@nixpkgs.nixlore.dev>
References: <112449@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112449#issuecomment-791690829
X-GitHub-Login: Ericson2314
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah i would rather the condition be macOS or Darwin than Clang too. There's no need to change clang on Linux, and there is a need to change non-clang on Darwin.
