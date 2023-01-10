From: "Flakebi" <Flakebi@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] amdvlk: 2022.Q3.5 -> 2022.Q4.4
Date: Tue, 10 Jan 2023 15:41:59 +0000
Message-ID: <206120.c1377463400@nixpkgs.nixlore.dev>
In-Reply-To: <206120@nixpkgs.nixlore.dev>
References: <206120@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/206120#issuecomment-1377463400
X-GitHub-Login: Flakebi
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`AMD_VULKAN_ICD` works as expected for me (with 2022.Q4.4 and 2022.Q3.5). Can you open an issue, so that we don’t spam this PR?

How did you install amdvlk? (I.e. are you using VK_ICD_FILENAMES or did you put it into `hardware.opengl.extraPackages`?)
What does `vulkaninfo --summary` show for you? it should contain 
```
Instance Layers: count = …
---------------------------
VK_LAYER_AMD_switchable_graphics_64 AMD switchable graphics layer                       1.3.235  version 1
```
