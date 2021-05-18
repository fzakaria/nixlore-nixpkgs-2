From: "thomasjm" <thomasjm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: CLING: `warning: argument unused during compilation: '-nostdinc++'`
Date: Tue, 18 May 2021 19:52:54 +0000
Message-ID: <123534.c843510269@nixpkgs.nixlore.dev>
In-Reply-To: <123534@nixpkgs.nixlore.dev>
References: <123534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123534#issuecomment-843510269
X-GitHub-Login: thomasjm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We include both C and C++ standard headers. It doesn't seem harmful to have the C++ ones on the system path when you're in C mode. (When you run on a traditional Linux system, clang will look at normal system paths and usually find them anyway, I think. Not sure if it has special logic changing this in C mode.)

Have you encountered any problems in C mode?
