From: "karantan" <karantan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mod_itk: init at 2.4.7-04
Date: Fri, 26 Nov 2021 09:21:10 +0000
Message-ID: <147015.c979814349@nixpkgs.nixlore.dev>
In-Reply-To: <147015@nixpkgs.nixlore.dev>
References: <147015@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/147015#issuecomment-979814349
X-GitHub-Login: karantan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> After reading through the documentation I'm fairly confident the "proper" way to do this would be what I said.

👍 

> If you don't mind me asking what is your usecase for this mpm? Perhaps a bunch of sites running legacy cgi scripts?

I was testing WordPress performance with apache & PHP-FPM vs apache & mod_itk. I had cases where PHP-FPM pools were consuming a lot of CPU and I wanted to test if anything changes if I remove it.

Technically I didn't need mod_itk for this, but it added the layer of security which PHP-FPM provided (i.e. stricter file and folder permissions).
