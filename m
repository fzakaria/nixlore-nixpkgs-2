From: "ca5ua1" <ca5ua1@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos/virtualisation.oci-containers: --cidfile flag breaks podman containers running in rootless mode.
Date: Sun, 19 Feb 2023 02:12:43 +0000
Message-ID: <207050.c1435818566@nixpkgs.nixlore.dev>
In-Reply-To: <207050@nixpkgs.nixlore.dev>
References: <207050@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/207050#issuecomment-1435818566
X-GitHub-Login: ca5ua1
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@busti Understandable. Packaging binary is a nightmare. 

In theory it sounds easy but when you encounter that auto dependency resolver start to build entire java WebViewer (or whatever was it) for no obvious reason on your poor 2 core laptop... is kinda brutal.
Or that you can't just build package with nix-build if default options for package isn't provided... Or manual buildng .nix of nixpkgs from repository gives you errors... Or...
