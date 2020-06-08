From: "doronbehar" <doronbehar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lyaml: init at 6.2.5-1, update almost all luarocks generated packages
Date: Mon, 08 Jun 2020 20:45:21 +0000
Message-ID: <89632.c640876927@nixpkgs.nixlore.dev>
In-Reply-To: <89632@nixpkgs.nixlore.dev>
References: <89632@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89632#issuecomment-640876927
X-GitHub-Login: doronbehar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> was changed to $LUAROCKS make --deps-mode=all --tree=$out ''${rockspecFilename} $PULSEAUDIO_EXTRA_VARIABLES ....

I don't understand - I never heard of this env variable before - `$PULSEAUDIO_EXTRA_VARIABLES`.

Now I notice, that also when I run `luarocks make` inside the `lua-pulseaudio` repo, `ldd` shows that the result `pulseaudio.so` is not well linked. Here's the output of `luarocks --verbose make --local ./pulseaudio-0.2-1.rockspec` when I run it inside my `lua-pulseaudio` repo (EDIT): Here's a gist:

https://gist.github.com/0fadaebd60bdf6ea0540f2b8990516de
