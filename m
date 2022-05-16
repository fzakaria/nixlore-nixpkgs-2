From: "roberth" <roberth@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate metadata for mapping makeWrapper, makeBinaryWrapper, etc. to wrapped executables
Date: Mon, 16 May 2022 21:26:26 +0000
Message-ID: <173289.c1128154103@nixpkgs.nixlore.dev>
In-Reply-To: <173289@nixpkgs.nixlore.dev>
References: <173289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173289#issuecomment-1128154103
X-GitHub-Login: roberth
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

https://github.com/NixOS/nixpkgs/pull/144722 also introduces a wrapping metadata file. It doesn't seem to be directly suitable for your use case(?), but perhaps an effort could be made to harmonize the formats to some degree.

> it wouldn't surprise me if there are other good uses for the information.

The implied switch to JSON would give others the opportunity to add any metadata they need but resholve didn't.
