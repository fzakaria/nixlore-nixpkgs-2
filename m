From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Vulkan apps doesn't work except vkcube
Date: Sat, 25 Jun 2022 19:33:58 +0000
Message-ID: <178539.c1166349383@nixpkgs.nixlore.dev>
In-Reply-To: <178539@nixpkgs.nixlore.dev>
References: <178539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/178539#issuecomment-1166349383
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`vulkan-loader` cannot be dynamically ~linked~ loaded if it's not in `LD_LIBRARY_PATH`.
[Example on Bevy](https://github.com/bevyengine/bevy/blob/main/docs/linux_dependencies.md#nixos).
