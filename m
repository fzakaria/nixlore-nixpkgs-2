From: "Steffen70" <Steffen70@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: ```flutter build ios``` fails
Date: Wed, 18 Sep 2024 13:08:04 +0000
Message-ID: <243448.c2358425762@nixpkgs.nixlore.dev>
In-Reply-To: <243448@nixpkgs.nixlore.dev>
References: <243448@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/243448#issuecomment-2358425762
X-GitHub-Login: Steffen70
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In my understanding iOS does not work and after all my research I created a shellHook that loads Flutter via the official Tarball into my Workspace and checks if the correct xCode version is present on the system. I only manage Java, AndroidSdk, Ruby etc. in my projects Nix Flake.
