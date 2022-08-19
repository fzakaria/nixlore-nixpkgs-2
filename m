From: "06kellyjac" <06kellyjac@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging Request] ryujinx-ldn
Date: Fri, 19 Aug 2022 08:52:01 +0000
Message-ID: <187020.c1220422963@nixpkgs.nixlore.dev>
In-Reply-To: <187020@nixpkgs.nixlore.dev>
References: <187020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187020#issuecomment-1220422963
X-GitHub-Login: 06kellyjac
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I agree with @IvarWithoutBones 

The release tar.gz would need patching not only of the shared objects the binary is linked to but also the other libraries that are loaded at runtime like libSDL2.so & libsoundio.so, but if someone does get it working then cool

Also I wouldn't really call it MIT licensed until the code is actually public, I'd license it as `unfree` or `unfreeRedistributable` if we get permission
