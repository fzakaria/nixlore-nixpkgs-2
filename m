From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pythonPackages.wxPython: fix build on darwin
Date: Sun, 11 Oct 2020 01:51:01 +0000
Message-ID: <99586.c706637050@nixpkgs.nixlore.dev>
In-Reply-To: <99586@nixpkgs.nixlore.dev>
References: <99586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99586#issuecomment-706637050
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@LnL7 what's the practice for darwin frameworks? I'm assuming the should be in buildInputs as they will likely need to be linked against.
