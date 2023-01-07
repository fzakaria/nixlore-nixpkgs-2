From: "wsx-udscbt" <wsx-udscbt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Package request: (Pop!_OS) COSMIC Epoch Desktop Environment
Date: Sat, 07 Jan 2023 22:29:59 +0000
Message-ID: <199563.c1374636238@nixpkgs.nixlore.dev>
In-Reply-To: <199563@nixpkgs.nixlore.dev>
References: <199563@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/199563#issuecomment-1374636238
X-GitHub-Login: wsx-udscbt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi, I just turned every components in https://github.com/pop-os/cosmic-epoch into flakes (see for example https://github.com/pop-os/cosmic-comp/pull/53) and hopefully this can be a first step in integrating the new COSMIC environment.
Currently all the components are Rust projects and hence I use `crane` in the flakes to package them.
I'm not sure if this adheres to the Rust packaging practices in `nixpkgs`, but maybe can be used as a starting point.
Also, much more work needs to be done on combining all the packaged components and nicely integrating the entire COSMIC environment into NixOS (a NixOS module or home-manager module?)

I am pretty new to all of those, and it would be great if someone more experienced can help with this effort.
Thank you!
