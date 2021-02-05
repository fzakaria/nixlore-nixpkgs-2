From: "thiagokokada" <thiagokokada@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] graalvm-ce: 20.3.0 -> 21.0.0
Date: Fri, 05 Feb 2021 15:27:56 +0000
Message-ID: <112042.c774102024@nixpkgs.nixlore.dev>
In-Reply-To: <112042@nixpkgs.nixlore.dev>
References: <112042@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/112042#issuecomment-774102024
X-GitHub-Login: thiagokokada
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

BTW PR https://github.com/NixOS/nixpkgs/pull/111864 shows that we can build `leiningen` projects from source using a small hack: https://github.com/NixOS/nixpkgs/blob/master/doc/languages-frameworks/maven.section.md#double-invocation. Maybe building everything from source is the answer for making it easier to do those GraalVM bumps, but AFAIK we still need to provide stubs for older/newer versions of GraalVM.
