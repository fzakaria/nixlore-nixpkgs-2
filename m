From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cemu: crash with Vulkan
Date: Wed, 07 Jun 2023 20:00:39 +0000
Message-ID: <236482.c1581428404@nixpkgs.nixlore.dev>
In-Reply-To: <236482@nixpkgs.nixlore.dev>
References: <236482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236482#issuecomment-1581428404
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When i set RADV in the settings, i get the same crash stacktrace (with amdvlk).

![Screenshot from 2023-06-07 21-52-44](https://github.com/NixOS/nixpkgs/assets/91113/17292859-f4e7-41fa-8b19-5bd3f3a74bd8)

Also when i start it with: `AMD_VULKAN_ICD=RADV cemu`

But when i uninstall amdvlk, the game works with RADV!
