From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Firefox does not take advantage of hardware acceleration even when aviable
Date: Thu, 24 Mar 2022 03:01:40 +0000
Message-ID: <157061.c1077018713@nixpkgs.nixlore.dev>
In-Reply-To: <157061@nixpkgs.nixlore.dev>
References: <157061@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/157061#issuecomment-1077018713
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Firefox 98.0.2 right now and I can confirm that VA-API with amdgpu works when disabling the RDD sandbox. This is awesome.

@KenMacD Thanks for your findings and linking the location in the firefox codebase. I think we can apply a patch in this case. Although on second thought if a fix can be applied to the wrapper that is a more stable fix.
