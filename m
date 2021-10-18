From: "leonardp" <leonardp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] phppgadmin: init at 7.13.0; nixos/phppgadmin: added phppgadmin module using php-fpm and nginx
Date: Mon, 18 Oct 2021 18:18:02 +0000
Message-ID: <115328.c946039432@nixpkgs.nixlore.dev>
In-Reply-To: <115328@nixpkgs.nixlore.dev>
References: <115328@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115328#issuecomment-946039432
X-GitHub-Login: leonardp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I finally managed to come back to this, thanks again for taking the time to review this.

I was able to incorporate all of your suggestions except for the usage of mkDefault.

Many other modules in `web-apps` also use this. The rationale behind this is that it doesn't really make sense to use the module without having the webroot pointing to the configured package the module builds.

I spent some time trying to get rid of using mkDefault but ended up with a lot of convoluted ways that didn't work in the end.
If can give me some pointers (or an example) on how to do this I will give it another try.
