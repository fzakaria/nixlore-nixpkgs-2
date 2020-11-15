From: "davidtwco" <davidtwco@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Ferdi: missing dependency
Date: Sun, 15 Nov 2020 13:34:49 +0000
Message-ID: <103440.c727570731@nixpkgs.nixlore.dev>
In-Reply-To: <103440@nixpkgs.nixlore.dev>
References: <103440@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103440#issuecomment-727570731
X-GitHub-Login: davidtwco
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I can reproduce this with Ferdi 5.5.0 as packaged in nixpkgs currently, but I've noticed that it doesn't occur with Ferdi 5.6.0-beta.2, you might consider adding [this snippet](https://github.com/NixOS/nixpkgs/issues/102969#issuecomment-723578590) to your configuration to use that newer version of Ferdi.
