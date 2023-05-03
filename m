From: "dev-null-undefined" <dev-null-undefined@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] More vulkan updates
Date: Wed, 03 May 2023 20:21:27 +0000
Message-ID: <229273.c1533683102@nixpkgs.nixlore.dev>
In-Reply-To: <229273@nixpkgs.nixlore.dev>
References: <229273@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229273#issuecomment-1533683102
X-GitHub-Login: dev-null-undefined
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this PR should be reverted since the vulkan-validation-layer does not build after the hash update probably because of `spirv-headers` and `spirv-tools` still not having updated to version `1.3.249` and it does not seem like that will happen any time soon.

@vcunat 
@K900 

[vulkan-validation-layer-1.3.249-build-fail](https://gist.github.com/dev-null-undefined/6b4d820ccb2dc555f6b54c7136780cdf)
