From: "j0hax" <j0hax@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: No Video after Rebuild on unstable
Date: Fri, 19 Mar 2021 19:13:14 +0000
Message-ID: <116619.c803053127@nixpkgs.nixlore.dev>
In-Reply-To: <116619@nixpkgs.nixlore.dev>
References: <116619@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116619#issuecomment-803053127
X-GitHub-Login: j0hax
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Problem has been resolved by manually setting `boot.kernelParams = [ "radeon.cik_support=0" "amdgpu.cik_support=1" ];` in configuration.nix as per the [wiki](https://nixos.wiki/wiki/AMD_GPU).

Strangely my graphics always worked without it being set before, but as everything is working now, I'll close.
