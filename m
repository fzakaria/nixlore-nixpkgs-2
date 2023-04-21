From: "nephalemsec" <nephalemsec@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] Updated Catppuccin gtk theme version from v0.4.1 -> v0.5.0
Date: Fri, 21 Apr 2023 06:18:21 +0000
Message-ID: <226725.c1517322164@nixpkgs.nixlore.dev>
In-Reply-To: <226725@nixpkgs.nixlore.dev>
References: <226725@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/226725#issuecomment-1517322164
X-GitHub-Login: nephalemsec
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> A simple version bump is not enough. Something changed in the build scripts that broke theme generation. Instead, we get the Colloid themes in the result directory instead.
> 
> ```
> $ l result/share/themes/
> dr-xr-xr-x - root  1 Jan  1970  Colloid-Dark
> dr-xr-xr-x - root  1 Jan  1970  Colloid-Dark-hdpi
> dr-xr-xr-x - root  1 Jan  1970  Colloid-Dark-xhdpi
> ```

I noticed this too. I also noticed my overlay didn't fix the control center overlapping the Gnome 44 added dropdown menus. Glad I'm not going crazy!
