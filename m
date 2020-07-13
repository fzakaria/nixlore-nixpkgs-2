From: "d4g" <d4g@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch to specialisation does not work
Date: Mon, 13 Jul 2020 15:11:44 +0000
Message-ID: <92999.c657618416@nixpkgs.nixlore.dev>
In-Reply-To: <92999@nixpkgs.nixlore.dev>
References: <92999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/92999#issuecomment-657618416
X-GitHub-Login: d4g
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could it be that #81848 has breaking side effects which were undetected before?

Also, there seems to be no documentation regarding this feature, except for inline. Are there any known limitations? For example:
-  I probably can't create a specialisation that uses a different kernel, if I cannot boot to it.
-  How would modules be handled? Would they be unloaded and then the new ones loaded? What if the blacklist changes?
