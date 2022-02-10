From: "Ralith" <Ralith@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] MoltenVK: init at 1.1.7
Date: Thu, 10 Feb 2022 18:48:20 +0000
Message-ID: <158534.c1035329459@nixpkgs.nixlore.dev>
In-Reply-To: <158534@nixpkgs.nixlore.dev>
References: <158534@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/158534#issuecomment-1035329459
X-GitHub-Login: Ralith
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> bumping nixpkgs deps as necessary

We definitely don't want to move nixpkgs onto unstable releases, especially now that Khronos upstream has gotten their act together with tags. I meant rather that it would be nice if moltenvk could be built against the tagged SDK versions of everything. Not sure that's a good idea if it's not the officially supported configuration, but maybe something to pursue with moltenvk upstream.
