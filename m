From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.mutter: 43.3 -> 43.4
Date: Mon, 27 Mar 2023 16:32:27 +0000
Message-ID: <223106.c1485456937@nixpkgs.nixlore.dev>
In-Reply-To: <223106@nixpkgs.nixlore.dev>
References: <223106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223106#issuecomment-1485456937
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm, if this focus change is expected or we simply don't care about what is focused, I imagine for the xorg test `DISPLAY=:0 xdotool mousemove 512 512 click 1` or `machine.wait_for_window()` should work, I just used this to workaround [the flaky Pantheon test](https://github.com/NixOS/nixpkgs/commit/2768866261ee21659edc6427f66d5b5b0f613752) recently, but I did not test this for the wayland test (I saw ydotool but haven't tried it yet).

(Though we probably need to re-read the changes and figure out why this happens first...)
