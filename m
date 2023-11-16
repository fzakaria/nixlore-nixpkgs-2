From: "lucasew" <lucasew@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: jupyter: Broken, Schema not found
Date: Thu, 16 Nov 2023 21:32:45 +0000
Message-ID: <255923.c1815348457@nixpkgs.nixlore.dev>
In-Reply-To: <255923@nixpkgs.nixlore.dev>
References: <255923@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/255923#issuecomment-1815348457
X-GitHub-Login: lucasew
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This is a known issue with notebook v7. [jupyter/notebook#6974](https://github.com/jupyter/notebook/issues/6974)
> 
> If this is a known porblem, should we delay adopting version 7 until things work?
> 
> > As a workaround, you can run it as a python library with the following commands.
> > ```shell
> > nix-shell -p 'python3.withPackages (ps: with ps; [notebook])'
> > jupyter notebook
> > ```
> 
> With this workaround, how do you install other kernels such as the wolfram or octave ones? For the wolfram one we currently have `wolfram-notebook`.

It looks up for kernels in .local/share/jupyter
