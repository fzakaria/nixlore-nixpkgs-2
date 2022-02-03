From: "IvarWithoutBones" <IvarWithoutBones@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] pythonPackages.ete3: init at 3.1.2
Date: Thu, 03 Feb 2022 23:46:19 +0000
Message-ID: <150972.c1029506509@nixpkgs.nixlore.dev>
In-Reply-To: <150972@nixpkgs.nixlore.dev>
References: <150972@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150972#issuecomment-1029506509
X-GitHub-Login: IvarWithoutBones
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When running nixpkgs-review on this, i got a missing module error when trying to execute `bin/ete3`: `ModuleNotFoundError: No module named 'numpy.core._multiarray_umath'`. Nix-code wise though, this looks good to me :relaxed:
