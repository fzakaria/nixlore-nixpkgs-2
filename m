From: "raboof" <raboof@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sweethome3d: 6.3 -> 6.4.2
Date: Tue, 17 Nov 2020 15:49:57 +0000
Message-ID: <97129.c729019028@nixpkgs.nixlore.dev>
In-Reply-To: <97129@nixpkgs.nixlore.dev>
References: <97129@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/97129#issuecomment-729019028
X-GitHub-Login: raboof
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Pass `--refresh` to `nix build` to ensure it always downloads the fresh tarball. The result of the build is placed under a `result` symlink in the current working directory, as with the older `nix-build`.

Gotcha!

After rebasing I don't see the stack trace you're showing above. Could you see if you still get it?

Unfortunately IIRC the opengl libraries can introduce some impurity (i.e. https://discourse.nixos.org/t/why-opengl-drivers-userspace-libraries-are-installed-as-system-profile-dependencies-not-application-dependencies/1863)
