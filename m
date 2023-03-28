From: "jian-lin" <jian-lin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] gnome.mutter: 43.3 -> 43.4
Date: Tue, 28 Mar 2023 02:09:33 +0000
Message-ID: <223106.c1486103938@nixpkgs.nixlore.dev>
In-Reply-To: <223106@nixpkgs.nixlore.dev>
References: <223106@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/223106#issuecomment-1486103938
X-GitHub-Login: jian-lin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://gitlab.gnome.org/GNOME/mutter/-/issues/2690 has been mentioned multiple times in this PR.  It happens when you open multiple windows of the same program on Wayland.  I do not think it makes our nixos tests fail. (if that is why you mention it)

What about downgrading mutter to 43.2?  In that case, there will not be any focus regressions until Gnome 44 lands.
