From: "fufexan" <fufexan@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Fri, 26 Apr 2024 22:18:27 +0000
Message-ID: <228586.c2080185744@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-2080185744
X-GitHub-Login: fufexan
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SimonBrandner looks like the overlay that bumps the wayland-protocols version is not applying for some reason. Make sure you're applying `inputs.hyprland.overlays.hyprland-packages`, not just `.hyprland`.

I'll try to add this info on the wiki, which will hopefully streamline the whole process of getting Hyprland to work on NixOS Stable.
