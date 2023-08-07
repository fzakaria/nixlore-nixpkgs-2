From: "terinjokes" <terinjokes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: sublime-music
Date: Mon, 07 Aug 2023 11:23:53 +0000
Message-ID: <247715.c1667676631@nixpkgs.nixlore.dev>
In-Reply-To: <247715@nixpkgs.nixlore.dev>
References: <247715@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/247715#issuecomment-1667676631
X-GitHub-Login: terinjokes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looking at `env-vars` in the build directory, I see that `/nix/store/jsz96qrygr1q7q8swjay4fyvw7caninq-python3.10-mpv-1.0.4/lib/python3.10/site-packages` is on the PYTHONPATH for the build. Do we need substitute the version in `requirements.txt`?
