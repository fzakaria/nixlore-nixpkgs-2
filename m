From: "cccslater" <cccslater@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plymouth not showing on reboot or shutdown
Date: Fri, 04 Apr 2025 14:47:22 +0000
Message-ID: <191620.c2778949899@nixpkgs.nixlore.dev>
In-Reply-To: <191620@nixpkgs.nixlore.dev>
References: <191620@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/191620#issuecomment-2778949899
X-GitHub-Login: cccslater
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> systemd.services.shutdown-delay = {
>     wantedBy = [ "multi-user.target" ];
>     before = [ "shutdown.target" ];
>     serviceConfig = {
>       Type = "simple";
>       ExecStart = "${pkgs.coreutils}/bin/sleep infinity";
>       ExecStopPost = "${pkgs.coreutils}/bin/sleep infinity";
>       TimeoutStopSec = 20;
>     };
>   };

This doesn't fix it for me, and I'm not having a rootfs error... Some other issue!
