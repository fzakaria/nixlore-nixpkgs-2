From: "vlinkz" <vlinkz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] calamares: fix calamares modules, add nixos modules, and add new iso
Date: Wed, 13 Apr 2022 03:17:22 +0000
Message-ID: <161788.c1097509653@nixpkgs.nixlore.dev>
In-Reply-To: <161788@nixpkgs.nixlore.dev>
References: <161788@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/161788#issuecomment-1097509653
X-GitHub-Login: vlinkz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So turns out that I did it to make the `users` module work, as it stores account info by creating accounts during the execution stage. The only thing I can't access from calamares global storage is the user's full name, but I'm making a patch and will make a pr upstream to give it in global storage as well. With that, I should be able to combine stuff and just have one module.
