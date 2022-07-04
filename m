From: "SuperSamus" <SuperSamus@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: amdgpu: Vulkan doesn't work if amdvlk is installed
Date: Mon, 04 Jul 2022 14:19:50 +0000
Message-ID: <179918.c1173876221@nixpkgs.nixlore.dev>
In-Reply-To: <179918@nixpkgs.nixlore.dev>
References: <179918@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/179918#issuecomment-1173876221
X-GitHub-Login: SuperSamus
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I bisected the cause: 8184235b6ca23749cea9c30b744f755b340855d9.
I have no idea why it does it with RADV, though it may be because I have both installed and using `AMD_VULKAN_ICD=RADV`. (I'll test with RADV only now)
