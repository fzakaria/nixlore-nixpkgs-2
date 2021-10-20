From: "legendofmiracles" <legendofmiracles@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/26] treewide: fix cffi-related cross-compilation
Date: Wed, 20 Oct 2021 19:55:54 +0000
Message-ID: <142301.c947989513@nixpkgs.nixlore.dev>
In-Reply-To: <142301@nixpkgs.nixlore.dev>
References: <142301@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/142301#issuecomment-947989513
X-GitHub-Login: legendofmiracles
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure if this fixes anything :sweat_smile:

I cross compiled the bcrypt python library, and then loaded it up on my rpi - but the error still appears - just not when compiling, instead when running. 

See here: https://media.discordapp.net/attachments/570351733780381697/900386597952966696/image0.jpg

I'll have to do more investigating, but it might be that all these changes achieve nothing...
