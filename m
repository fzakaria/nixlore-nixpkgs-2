From: "ggreif" <ggreif@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] llvmPackages_11: start with 11.0.0rc2
Date: Wed, 19 Aug 2020 16:34:42 +0000
Message-ID: <94204.c676532349@nixpkgs.nixlore.dev>
In-Reply-To: <94204@nixpkgs.nixlore.dev>
References: <94204@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94204#issuecomment-676532349
X-GitHub-Login: ggreif
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately the macOS build fails with https://github.com/NixOS/nixpkgs/pull/94204#issuecomment-667957332 and I have no time right now to fix it. Probably easy to build a monorepo-like layout from the downloaded tarballs, and I assume that not even all are needed. But I have no time right now to do the grunt work, so we can either merge this and accept that Darwin is broken, or start working on it. Polly is well out of my reach, sorry.
