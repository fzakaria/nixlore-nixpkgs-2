From: "SuperSandro2000" <SuperSandro2000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: initrd.secrets of previous generations prevent to switch to new generation
Date: Sat, 14 May 2022 22:15:51 +0000
Message-ID: <114594.c1126819807@nixpkgs.nixlore.dev>
In-Reply-To: <114594@nixpkgs.nixlore.dev>
References: <114594@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114594#issuecomment-1126819807
X-GitHub-Login: SuperSandro2000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I ran into the same issue today while installing my nixos system and only having temporarily ``boot.initrd.network.*`` set. I am not sure why the script is not properly regenerated and impure.
