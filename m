From: "eraserhd" <eraserhd@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: kitty tests fail on Darwin
Date: Thu, 12 Nov 2020 22:15:42 +0000
Message-ID: <103638.c726372678@nixpkgs.nixlore.dev>
In-Reply-To: <103638@nixpkgs.nixlore.dev>
References: <103638@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/103638#issuecomment-726372678
X-GitHub-Login: eraserhd
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This is the fallback font:

```
Face(family=JuliaMono, full_name=JuliaMono Light, postscript_name=JuliaMono-Light, path=/Library/Fonts/JuliaMono-Light.ttf, units_per_em=2048, ascent=12.2, descent=3.7, leading=0.1, point_sz=0.0, scaled_point_sz=14.7, underline_position=-1.0 underline_thickness=0.1)
```

Funny thing is that I had it installed earlier, but I removed it, Font Book says it is not installed and the files cannot be located by `mdfind`... 

Time to reboot, *sigh*
