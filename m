From: "GrabbenD" <GrabbenD@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [AMDGPU/Mesa] Wrong primary adapter with dual GPU setup?
Date: Fri, 28 Apr 2023 14:08:54 +0000
Message-ID: <228586.c1527627060@nixpkgs.nixlore.dev>
In-Reply-To: <228586@nixpkgs.nixlore.dev>
References: <228586@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228586#issuecomment-1527627060
X-GitHub-Login: GrabbenD
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the details @vcunat!
Kudos to @fufexan for leaving a workaround for the Hyprland compositor (`inputs.hyprland.inputs.nixpkgs.follows = "nixpkgs"`). Although I'm not sure how to do it outside of Flakes (in Legacy Nix) which leaves me with no hardware acceleration 🙁
