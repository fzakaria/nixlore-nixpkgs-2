From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: buildDotnetPackage: xbuild tool is deprecated and will be removed in future updates, use msbuild instead
Date: Wed, 02 Mar 2022 15:59:27 +0000
Message-ID: <162387.c1057090347@nixpkgs.nixlore.dev>
In-Reply-To: <162387@nixpkgs.nixlore.dev>
References: <162387@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/162387#issuecomment-1057090347
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Yeah, `buildDotnetPackage` is pretty ancient. I've been planning to rewrite it for a while now, or potentially combining it with `buildDotnetModule` since I think we can reuse a few things. I'll get on that after all major `buildDotnetModule` functionality is implemented :+1:
