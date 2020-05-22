From: "eadwu" <eadwu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: How to use Pipewire to replace PulseAudio?
Date: Fri, 22 May 2020 18:26:04 +0000
Message-ID: <88596.c632840682@nixpkgs.nixlore.dev>
In-Reply-To: <88596@nixpkgs.nixlore.dev>
References: <88596@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/88596#issuecomment-632840682
X-GitHub-Login: eadwu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`pw-pulse` looks like it just sets `LD_LIBRARY_PATH` so probably just setting up symlinks with lower priority would work.
