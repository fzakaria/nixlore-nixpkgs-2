From: "qbit" <qbit@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/git: add extraConfig option
Date: Tue, 20 Dec 2022 23:01:06 +0000
Message-ID: <207049.c1360422667@nixpkgs.nixlore.dev>
In-Reply-To: <207049@nixpkgs.nixlore.dev>
References: <207049@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/207049#issuecomment-1360422667
X-GitHub-Login: qbit
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Specifically [this](https://git-scm.com/docs/git-config#_includes) behavior:

> The contents of the included file are inserted immediately, as if they had been found at the location of the include directive. If the value of the variable is a relative path, the path is considered to be relative to the configuration file in which the include directive was found. See below for examples.

Without adding ordering to the options (is that even possible?), we are breaking this feature of gitconfig.
