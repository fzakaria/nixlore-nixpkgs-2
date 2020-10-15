From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] linuxPackages.cpupower-gui: init at 1.0.0
Date: Thu, 15 Oct 2020 21:20:29 +0000
Message-ID: <100120.c709596992@nixpkgs.nixlore.dev>
In-Reply-To: <100120@nixpkgs.nixlore.dev>
References: <100120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/100120#issuecomment-709596992
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Such a subtle difference. Was not aware that there is a distinction there.
> Now using `$out`.

in normal bash, `${out}` is valid syntax for referencing the value of a variable. If you don't want nix to do anitquotation, you can also do `''${out}`, but that usually only necessary for bash arrays (e.g. `''${qtWrapperArgs[@]}`)
