From: "MayNiklas" <MayNiklas@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] nixos/owncast: init at 0.0.8
Date: Sat, 11 Sep 2021 16:46:14 +0000
Message-ID: <136233.c917436820@nixpkgs.nixlore.dev>
In-Reply-To: <136233@nixpkgs.nixlore.dev>
References: <136233@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136233#issuecomment-917436820
X-GitHub-Login: MayNiklas
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@aanderse Thank you for the fixes and improvements! The way you handled those special cases makes a lot of sense to me!
I learned something for sure; really helpful!

I copied your changes into the PR - thank you!

To my understanding, there is only one big thing to do:
- including `static/` & `webroot/` in the package
- creating a `preStart` phase within the service

I will take myself some time for those changes:
I'm not sure about the package part yet and I will need to study some documentation.

If I understood you correct, we want to create `static/` & `webroot/` when executing the package -> we want to move the preStart into the package itself?

I'm really thankful for your input - it helped a lot!
