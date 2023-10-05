From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: libredirect failing to build with clang 16
Date: Thu, 05 Oct 2023 22:20:20 +0000
Message-ID: <259156.c1749734978@nixpkgs.nixlore.dev>
In-Reply-To: <259156@nixpkgs.nixlore.dev>
References: <259156@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/259156#issuecomment-1749734978
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Dropping down to v13 makes the `libredirect` work again. (SIP still disabled) Tested with https://github.com/viraptor/nixpkgs/commit/cb6a824248a5357542c7f78c5bfcae938316cbd4
