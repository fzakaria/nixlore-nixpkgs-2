From: "Shawn8901" <Shawn8901@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: php-fileinfo-8.1.14 fails to build
Date: Thu, 23 Mar 2023 17:44:58 +0000
Message-ID: <200864.c1481622108@nixpkgs.nixlore.dev>
In-Reply-To: <200864@nixpkgs.nixlore.dev>
References: <200864@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/200864#issuecomment-1481622108
X-GitHub-Login: Shawn8901
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I came around the issue due having fails on the package on 8.1.16 on my hydra instance.
The build failure is reproducible on all my tried ZFS systems (so where the store is a ZFS), as soon as i switch to an host that has ext4 as store it passes all tests and the build is fine (so as i am using a flaked system moving the builder is quite simple and due that i am pretty sure of building the same thing, but the produced hashes are also matching).

Dont know if that helps further.
