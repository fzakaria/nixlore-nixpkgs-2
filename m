From: "rht" <rht@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Launching either Brave, Chromium, or Kitty freezes the system with loud CPU fan on latest unstable
Date: Tue, 02 Feb 2021 15:40:30 +0000
Message-ID: <111657.c771724714@nixpkgs.nixlore.dev>
In-Reply-To: <111657@nixpkgs.nixlore.dev>
References: <111657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/111657#issuecomment-771724714
X-GitHub-Login: rht
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I managed to recover my passwords. All I did was to delete the `Login Data` file from `~/.config/BraveSoftware/Default` and then launched Brave. 

> When I did a rollback to the version before upgrade, the problem persist.

This is no longer true. The problem has gone when I did the rollback. I have tried doing an upgrade again though, with the same freezes problem.
