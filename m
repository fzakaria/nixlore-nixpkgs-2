From: "jarkad" <jarkad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS: nvidia module requires `pkgsi686Linux.nvidia-vaapi-driver` to be built
Date: Fri, 15 Sep 2023 15:26:43 +0000
Message-ID: <241539.c1721463634@nixpkgs.nixlore.dev>
In-Reply-To: <241539@nixpkgs.nixlore.dev>
References: <241539@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/241539#issuecomment-1721463634
X-GitHub-Login: jarkad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had this issue too. Removing `"i686-windows"` from `boot.binfmt.emulatedSystems` fixed it. See #250745.
