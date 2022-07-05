From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprpaper: init at unstable-2022-07-04
Date: Tue, 05 Jul 2022 04:16:29 +0000
Message-ID: <180192.r1028030736@nixpkgs.nixlore.dev>
In-Reply-To: <180192@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192#pullrequestreview-1028030736
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Result of `nixpkgs-review pr 180192` run on x86_64-linux [1](https://github.com/Mic92/nixpkgs-review)

  1 package built:

- hyprpaper

Minor, but when running, the app prints out where it was built from: https://github.com/hyprwm/hyprpaper/blob/ae2c232afcbac705a1621c38be499ea302b0628f/src/main.cpp#L6
The current build process does not pass those variables in: https://github.com/hyprwm/hyprpaper/blob/fdaea3d78af54b18c70e04f691bb035d02e5ab6f/CMakeLists.txt#L21

Would be nice to get `rev` in there.
