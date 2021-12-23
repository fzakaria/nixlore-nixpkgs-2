From: "pmenke-de" <pmenke-de@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: citrix_workspace: "The option "-icaroot" is invalid"
Date: Thu, 23 Dec 2021 14:50:40 +0000
Message-ID: <151885.c1000353929@nixpkgs.nixlore.dev>
In-Reply-To: <151885@nixpkgs.nixlore.dev>
References: <151885@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/151885#issuecomment-1000353929
X-GitHub-Login: pmenke-de
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @asbachb,

thanks for reporting. I've also encountered this behavior as of a couple versions ago (see here https://github.com/NixOS/nixpkgs/pull/127254#issuecomment-864886527).
Back then i proposed to remove the `-icaroot` option from the invocation, as it worked for me perfectly fine without it.

I somewhat lost the means and thus motivation to further investigate this issue though, as i no longer use / need / have-access-to citrix-workspace stuff.

Could you test the patch from my comment if it a) still works, and b) fixes the issue for you?

Thank you and kind Regards, Philipp
