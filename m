From: "delroth" <delroth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] fltk: support cross-compilation
Date: Thu, 12 May 2022 16:54:35 +0000
Message-ID: <172280.c1125219254@nixpkgs.nixlore.dev>
In-Reply-To: <172280@nixpkgs.nixlore.dev>
References: <172280@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/172280#issuecomment-1125219254
X-GitHub-Login: delroth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Any reason why this is reusing withExamples and not just setting BUILD_TEST to stdenv.buildPlatform == stdenv.hostPlatform?
