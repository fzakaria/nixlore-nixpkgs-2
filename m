From: "cyclic-pentane" <cyclic-pentane@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Wireplumber completely broke audio and video playback
Date: Wed, 09 Mar 2022 00:23:04 +0000
Message-ID: <163066.c1062423865@nixpkgs.nixlore.dev>
In-Reply-To: <163066@nixpkgs.nixlore.dev>
References: <163066@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163066#issuecomment-1062423865
X-GitHub-Login: cyclic-pentane
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

With `nix repl`, I've confirmed that something in my config indeed causes `services.pipewire.enable` to be set to true, but `services.pipewire.{alsa,jack,pulse}.enable` are all false.
