From: "olivia-fl" <olivia-fl@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] yabai: 3.3.10 -> 4.0.4
Date: Thu, 29 Sep 2022 17:27:08 +0000
Message-ID: <188322.c1262586842@nixpkgs.nixlore.dev>
In-Reply-To: <188322@nixpkgs.nixlore.dev>
References: <188322@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/188322#issuecomment-1262586842
X-GitHub-Login: olivia-fl
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The `yabai-load-sa` script has the same result, and yeah, in both cases I'm launching it as root.

After the installation attempt, I restarted yabai and then tested `yabai -m space --create`. It says "cannot create space due to an error with the scripting-addition", which I guess doesn't necessarily mean that the installation failed.
