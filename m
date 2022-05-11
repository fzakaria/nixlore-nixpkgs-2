From: "mnuccioarpae" <mnuccioarpae@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Unable to open VSCode
Date: Wed, 11 May 2022 07:36:54 +0000
Message-ID: <172450.c1123293988@nixpkgs.nixlore.dev>
In-Reply-To: <172450@nixpkgs.nixlore.dev>
References: <172450@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/172450#issuecomment-1123293988
X-GitHub-Login: mnuccioarpae
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > I have the same issue, but it works with:
> > ```
> > code --enable-features=UseOzonePlatform --ozone-platform=wayland
> > ```
> 
> Doesn't work for me, are you on wayland?

Yes, but it also work on X11 using:
```
code --enable-features=UseOzonePlatform --ozone-platform=x11
```

I do not know why it works, and I have no time for debugging now, sorry.
