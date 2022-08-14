From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Environment files: changes in files are not saved after system reboot
Date: Sun, 14 Aug 2022 05:50:53 +0000
Message-ID: <186420.c1214290723@nixpkgs.nixlore.dev>
In-Reply-To: <186420@nixpkgs.nixlore.dev>
References: <186420@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/186420#issuecomment-1214290723
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Are you sure you're booting into the right generation?

Might be running into one of the bugs where /boot fills up and adding new boot entries fails without being very obvious in the log. If that's it you can use `nix-collect-garbage` then switch again to free up space.
