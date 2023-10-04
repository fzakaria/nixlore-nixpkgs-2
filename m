From: "kevin-stuart" <kevin-stuart@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Packaging request: SiriKali
Date: Wed, 04 Oct 2023 07:37:05 +0000
Message-ID: <214950.c1746307165@nixpkgs.nixlore.dev>
In-Reply-To: <214950@nixpkgs.nixlore.dev>
References: <214950@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/214950#issuecomment-1746307165
X-GitHub-Login: kevin-stuart
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you very much for this insight. I did not realize that nix-shell was using the stable channel. I actually had a NixOS machine that I used for testing this. According to the FAQ you just have to use `nix-shell -I nixpkgs=channel:nixpkgs-unstable -p somepackage` to use unstable. And it worked!

I am still a bit confused about the whole "This package is not available on any platform." thing. But Sirikali works on my NixOS machine now. Thank you again!
