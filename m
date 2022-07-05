From: "viraptor" <viraptor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] hyprpaper: init at unstable-2022-07-04
Date: Tue, 05 Jul 2022 10:55:13 +0000
Message-ID: <180192.c1174922596@nixpkgs.nixlore.dev>
In-Reply-To: <180192@nixpkgs.nixlore.dev>
References: <180192@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/180192#issuecomment-1174922596
X-GitHub-Login: viraptor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

As far as I can tell the `execute_process` is not conditional, right? As in, you can't just set the variable directly without modifying the cmake file? If that's the case, then probably allowing git to work would be better than a fragile rewriting of the script.
