From: "l0b0" <l0b0@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixos-rebuild cannot be made to build locally with a remote target
Date: Wed, 18 Jan 2023 23:44:37 +0000
Message-ID: <211459.c1396239685@nixpkgs.nixlore.dev>
In-Reply-To: <211459@nixpkgs.nixlore.dev>
References: <211459@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211459#issuecomment-1396239685
X-GitHub-Login: l0b0
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@robryk If I understand correctly, `--build-host localhost` should result in the build happening on the host called localhost, which very likely is the local host. The only overhead should be an SSH connection to localhost, which should be tiny.
