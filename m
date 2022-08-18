From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [Packaging Request] ryujinx-ldn
Date: Thu, 18 Aug 2022 18:33:33 +0000
Message-ID: <187020.c1219808308@nixpkgs.nixlore.dev>
In-Reply-To: <187020@nixpkgs.nixlore.dev>
References: <187020@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/187020#issuecomment-1219808308
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi! I am one of the maintainers of the existing Ryujinx package and thought I'd give my two cents on this.

The source code for Ryujinx LDN is currently not released, because of that we would have to `patchelf` a precompiled binary which can be quite a pain with dotnet application if I recall correctly.

I've also talked to upstream devs about this version before, i believe they said the code needs a rework and won't be released to the public before that's done. Based on the link in the issue description it also hasn't been updated for quite a while.

I'm personally inclined to wait with packaging this build until that's finished.
