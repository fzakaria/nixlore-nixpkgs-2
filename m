From: "roman" <roman@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] locate-dominating-file: init 0.0.1
Date: Tue, 31 Jan 2023 17:36:31 +0000
Message-ID: <210256.c1410797227@nixpkgs.nixlore.dev>
In-Reply-To: <210256@nixpkgs.nixlore.dev>
References: <210256@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/210256#issuecomment-1410797227
X-GitHub-Login: roman
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @abathur,

Thanks for reaching out. 

Coming from a curiosity standpoint, I'm confused about the differences between having `getopt` explicitly as a dependency in the derivation vs using `resholve.mkDerivation`. I noticed on your diff that I still need to list `getopt` in the `solutions` section of the derivation, so why not just include the `getopt` package?

I'll be updating this derivation soon to accommodate the tests in macOS, I'll also try to update the CI in the project to asses if I can have a darwin backend in GHA.
