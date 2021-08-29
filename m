From: "r-burns" <r-burns@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] portaudio: remove Werror
Date: Sun, 29 Aug 2021 08:21:42 +0000
Message-ID: <136060.c907751031@nixpkgs.nixlore.dev>
In-Reply-To: <136060@nixpkgs.nixlore.dev>
References: <136060@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136060#issuecomment-907751031
X-GitHub-Login: r-burns
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Compiler warnings are always upstream issues. It's not nixpkgs' fault that some package is triggering -Werror=implicit-whatever, and fixing these isn't relevant to our job as packagers IMO.
