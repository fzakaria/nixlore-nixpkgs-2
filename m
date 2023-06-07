From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Cemu: crash with Vulkan
Date: Wed, 07 Jun 2023 19:38:25 +0000
Message-ID: <236482.c1581402489@nixpkgs.nixlore.dev>
In-Reply-To: <236482@nixpkgs.nixlore.dev>
References: <236482@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/236482#issuecomment-1581402489
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If it manages to at least launch successfully, it's probably an upstream issue.
I noticed you are using amdvlk. Have you tried using RADV? (Uninstall amdvlk, or set the environment variable `AMD_VULKAN_ICD=RADV`)
