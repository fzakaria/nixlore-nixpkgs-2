From: "benley" <benley@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] cf-terraforming: init at 0.8.5
Date: Sun, 18 Sep 2022 18:25:21 +0000
Message-ID: <191522.c1250361777@nixpkgs.nixlore.dev>
In-Reply-To: <191522@nixpkgs.nixlore.dev>
References: <191522@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191522#issuecomment-1250361777
X-GitHub-Login: benley
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > Could you also add `testers.testVersion`?
> 
> I will add this, but as far as I know it won't accomplish very much because the build process embeds the version string from nixpkgs into the binary, so it won't actually be testing that the version matches the upstream code.

...though I suppose it will verify that the version string we set via ldflags actually works, so that's useful.
