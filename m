From: "jmbaur" <jmbaur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] systemd: Remove duplicate meson flag for sysusers
Date: Tue, 26 Sep 2023 16:21:08 +0000
Message-ID: <257398.c1735873322@nixpkgs.nixlore.dev>
In-Reply-To: <257398@nixpkgs.nixlore.dev>
References: <257398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/257398#issuecomment-1735873322
X-GitHub-Login: jmbaur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah I am not! I was messing around with using `systemdMinimal` and noticed the duplicate. I have not tried sysusers yet, but it definitely looks like we could replace `update-users-groups.pl` with it!
