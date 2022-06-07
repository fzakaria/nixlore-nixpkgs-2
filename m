From: "rnhmjoj" <rnhmjoj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/picom: add useLocalConfig option
Date: Tue, 07 Jun 2022 11:58:05 +0000
Message-ID: <176373.c1148568958@nixpkgs.nixlore.dev>
In-Reply-To: <176373@nixpkgs.nixlore.dev>
References: <176373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/176373#issuecomment-1148568958
X-GitHub-Login: rnhmjoj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've been using the compton (now picom) for quite some time, but I have to say I don't quite like this option.
I'm not aware of any other NixOS option to explicitely make the configuration impure.

>  so user have to use services.picom.settings for some options like blur-*, 

I don't see this as a negative, it's actually the recommended way to implement most options since RFC 0042.

>  considering most picom users alreay have their own picom config, it's easier for them by this option.

In that case why not ad an option to provide the `configFile`? This is more common and would be pure.
