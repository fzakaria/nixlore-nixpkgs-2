From: "dakling" <dakling@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Paraview crashes on startup
Date: Thu, 27 Aug 2020 14:22:40 +0000
Message-ID: <96458.c681981121@nixpkgs.nixlore.dev>
In-Reply-To: <96458@nixpkgs.nixlore.dev>
References: <96458@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/96458#issuecomment-681981121
X-GitHub-Login: dakling
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the fast replies!

> Can you try if
> export LIBGL_ALWAYS_INDIRECT=y
> changes anything?

This does not change anything.

> Or is the X server on your local machine?

Yes, I am running paraview on my local machine.

> See also: #9415

I have tried some of the suggestions (using nixGL and the one involving patchelf) but both did not work either (though using nixGL I couldn't even start glxgears, which otherwise works, so maybe I need to look into that a bit further)
