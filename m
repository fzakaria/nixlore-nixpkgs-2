From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cudaPackages_10_1.cudatoolkit: postFixup broken
Date: Tue, 25 Jul 2023 00:03:36 +0000
Message-ID: <244429.c1648779670@nixpkgs.nixlore.dev>
In-Reply-To: <244429@nixpkgs.nixlore.dev>
References: <244429@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244429#issuecomment-1648779670
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Possible solution
>
>while IFS= read ... ; do
>  patchelf ...
>done < <(find ...)

is there a reason to prefer this over an `optionalString` based on the major cuda version?
