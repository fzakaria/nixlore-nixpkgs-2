From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ryujinx: init at 1.0.5160
Date: Mon, 10 Aug 2020 17:45:10 +0000
Message-ID: <94329.c671494683@nixpkgs.nixlore.dev>
In-Reply-To: <94329@nixpkgs.nixlore.dev>
References: <94329@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94329#issuecomment-671494683
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> (Ryujinx:32583): GLib-GIO-ERROR **: 18:04:21.525: No GSettings schemas are installed on the system
> zsh: abort (core dumped)  ./result/bin/Ryujinx

oh, may need to have `glib` in buildInputs for that to work
