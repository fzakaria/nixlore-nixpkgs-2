From: "D3vil0p3r" <D3vil0p3r@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Declarative user profile pictures
Date: Sat, 27 Jan 2024 02:52:36 +0000
Message-ID: <163080.c1912929990@nixpkgs.nixlore.dev>
In-Reply-To: <163080@nixpkgs.nixlore.dev>
References: <163080@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/163080#issuecomment-1912929990
X-GitHub-Login: D3vil0p3r
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> It's interesting that the Arch Wiki recommends this as one of the options:
> 
> > Alternatively, create the image file as /home/username/.face and skip the next step if the defaults already point to the user home directory path
> 
> Of course, this won't work since the home directory won't be readable. Does it expect the user to `chmod 755` their home directory, or is there something I'm missing here?

You don't need `chmod 755`. More precisely, it does not need write permission in `home` folder. It needs only exec permission, so `chmod 711`.

PS: @jonathan-conder your solution seems nice. Why don't you implement it as module in Nixpkgs?
