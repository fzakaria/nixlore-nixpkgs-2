From: "howdoicomputer" <howdoicomputer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: There isn't a clear canonical way to refer to a specific package version.
Date: Thu, 29 Apr 2021 02:46:46 +0000
Message-ID: <93327.c828905452@nixpkgs.nixlore.dev>
In-Reply-To: <93327@nixpkgs.nixlore.dev>
References: <93327@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93327#issuecomment-828905452
X-GitHub-Login: howdoicomputer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you @dnr. Super helpful. I had a feeling that Nix would be able to accomplish this since the documentation literally yells it at you as a selling point but, boy howdy, I could not figure out how to do it. Like at all.

Now that I read your post I can see why this issue exists; this is not at all ergonomic or straightforward. Shouldn't this be in the documentation somewhere? I'm brand new to Nix so I don't know if documentation for this exists (maybe in a "piece it together from several sources" kind of way).

Oh, and I picked NixOS because the build tool chain for producing an artifact is literally fantastic. I was originally looking at `archiso` but the method for producing an OVA or an ISO was easy breezy. For example, the [generators](https://github.com/nix-community/nixos-generators) project is just amazing. It's like producing static binaries in Go. Sure, every language can do it but it felt really easy using the generator project.

One last question, when you say `Then put this in your directory with terraform 0.11:` do you mean in the same directory as a module/project? Or in your `configuration.nix`? This looks like build instructions but I'm more interested in "use this version globally but use this version locally when needed." That's a pretty common use case for programming languages. Especially pertinent in this use case because Terraform binary versions can be incompatible with the state that's created by other versions. Can I put both blocks in `configuration.nix`, have them installed into the OVA, and then use `nix-env` to load a specific version?
