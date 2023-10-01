From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/knot: compatibility with 23.05 config
Date: Sun, 01 Oct 2023 08:56:55 +0000
Message-ID: <258361.c1742011947@nixpkgs.nixlore.dev>
In-Reply-To: <258361@nixpkgs.nixlore.dev>
References: <258361@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258361#issuecomment-1742011947
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still, the warning... maybe using `mkChangedOptionModule` was a bad idea?
> trace: warning: The option `services.knot.extraConfig` defined in `makeTest parameters` has been changed to `services.knot.settingsFile` that has a different type. Please read `services.knot.settingsFile` documentation and update your configuration accordingly.
