From: "jfvillablanca" <jfvillablanca@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] onagre: fix add dependencies and wrap binary
Date: Wed, 31 May 2023 21:12:16 +0000
Message-ID: <235072.c1570964286@nixpkgs.nixlore.dev>
In-Reply-To: <235072@nixpkgs.nixlore.dev>
References: <235072@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235072#issuecomment-1570964286
X-GitHub-Login: jfvillablanca
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

May I ask what your graphics card is? The `'Error in Surface::configure: invalid surface'` issue was actually raised by the author, oknozor, to iced-rs

https://github.com/iced-rs/iced/issues/1129

And was resolved by the user having the problem by installing `vulkan-intel` from AUR. 

https://github.com/oknozor/onagre/issues/35#issuecomment-984070036

My machine is on AMD so I might be missing the appropriate AMD driver and I also am in i3. 
I tried adding `amdvlk` then `vulkan-extension-layer` to `LD_LIBRARY_PATH` but it did not change anything. 

Maybe this gives you an idea on what runtime dependencies could be missing to make this reproducible? I'm not really familiar with graphics software.
