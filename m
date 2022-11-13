From: "dasj19" <dasj19@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] headphones: 0.6.0-beta.5 -> 0.6.0
Date: Sun, 13 Nov 2022 20:01:35 +0000
Message-ID: <200987.r1178290745@nixpkgs.nixlore.dev>
In-Reply-To: <200987@nixpkgs.nixlore.dev>
References: <200987@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/200987#pullrequestreview-1178290745
X-GitHub-Login: dasj19
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Build succeeded with nix-review however when i run the binary I encounter this:
```
headphones 
Cannot write to the data directory: /nix/store/lhq7lc8ndrl4wkwk2aisc01vnmfd7prc-headphones-0.6.0/opt/headphones. Exiting...
```
The app should not attempt to write in the nix store...
