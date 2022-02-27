From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Logrotate adds bloat to installation media closure
Date: Sun, 27 Feb 2022 01:01:43 +0000
Message-ID: <162001.c1052883067@nixpkgs.nixlore.dev>
In-Reply-To: <162001@nixpkgs.nixlore.dev>
References: <162001@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162001#issuecomment-1052883067
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> convert the module from extraConfig to "free form" from an attrset
    check if the 'mail' attribute is set anywhere then pass --mail ${pkgs.mailutils}/bin/mail option to service start. Possibly add an extra toggle as well if autodetection fails or they use extraConfig.

i like this solution
when [RFC42](https://github.com/NixOS/rfcs/pull/42) options are added then the extraConfig option should be removed
