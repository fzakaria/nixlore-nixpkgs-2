From: "zeratax" <zeratax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: gnome crashes instantly using wayland
Date: Sat, 19 Jun 2021 22:10:41 +0000
Message-ID: <127501.c864469906@nixpkgs.nixlore.dev>
In-Reply-To: <127501@nixpkgs.nixlore.dev>
References: <127501@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/127501#issuecomment-864469906
X-GitHub-Login: zeratax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

oh so this just happens with nvidia's proprietary drivers apparently. is there something to be done about that?
gdm at least doesn't show wayland if nvidia drivers are installed, i think sddm should probably do the same.
guess i can close this and open a new issue against sddm?
