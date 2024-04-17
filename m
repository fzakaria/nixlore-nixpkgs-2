From: "gotjoshua" <gotjoshua@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xrdp configuration cannot easily get access to xsession start scripts
Date: Wed, 17 Apr 2024 17:57:12 +0000
Message-ID: <126265.c2061893259@nixpkgs.nixlore.dev>
In-Reply-To: <126265@nixpkgs.nixlore.dev>
References: <126265@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/126265#issuecomment-2061893259
X-GitHub-Login: gotjoshua
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It can be enabled in the Settings app. You will also need to open the relevant port in firewall.

true, but not with declarative config.

i adapted the settings from above and elsewhere, and got a working setup
needed to also patch the service ExecStart cmd as it was only binding to ipv6
https://gist.github.com/gotjoshua/3d7c51a76b3d74b213fc86e32cea3935#file-configuration-nix-L38-L46

maybe it helps another poor soul looking for help with xrdp config shenanigans
