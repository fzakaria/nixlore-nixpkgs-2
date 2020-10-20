From: "jmpunkt" <jmpunkt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] luxcorerender: fix compilation
Date: Tue, 20 Oct 2020 19:28:53 +0000
Message-ID: <101195.c713088668@nixpkgs.nixlore.dev>
In-Reply-To: <101195@nixpkgs.nixlore.dev>
References: <101195@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101195#issuecomment-713088668
X-GitHub-Login: jmpunkt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Does not fix the problem. CMake silently disables OpenCL (prints an error message but does not fail). Looking further into this and create a new PR if the problem is solved.
