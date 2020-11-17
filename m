From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: binutils postFixup is non-portable
Date: Tue, 17 Nov 2020 08:48:13 +0000
Message-ID: <103978.c728781014@nixpkgs.nixlore.dev>
In-Reply-To: <103978@nixpkgs.nixlore.dev>
References: <103978@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103978#issuecomment-728781014
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'm not sure if using `${stdEnv.hostPlatform.extensions.sharedLibrary}` instead of .so is sufficient.

I don't have access to a darwin machine, so it may be hard to move forward unless there's someone who will do such checks.
