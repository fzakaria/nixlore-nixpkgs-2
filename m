From: "imincik" <imincik@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Incomplete documentation for "build-vm" options (can be used only inside "virtualisation.vmVariant")
Date: Wed, 02 Nov 2022 20:35:26 +0000
Message-ID: <196755.c1301195840@nixpkgs.nixlore.dev>
In-Reply-To: <196755@nixpkgs.nixlore.dev>
References: <196755@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/196755#issuecomment-1301195840
X-GitHub-Login: imincik
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My idea would be moving all options under `virtualisation.nixosVM` (open to suggestions), defining a `boot.isVM`, similar to `boot.isContainer` and setting the equivalent of
> 
> ```
> virtualisation.nixosVM.enable = mkDefault boot.isVM
> ```

Yes, I like this idea.
