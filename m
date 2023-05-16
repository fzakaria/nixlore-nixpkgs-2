From: "waot" <waot@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: `keyd` only remaps laptop keyboard
Date: Tue, 16 May 2023 09:05:16 +0000
Message-ID: <226346.c1549281279@nixpkgs.nixlore.dev>
In-Reply-To: <226346@nixpkgs.nixlore.dev>
References: <226346@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/226346#issuecomment-1549281279
X-GitHub-Login: waot
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Can you try and If it doesn't work, let me know, I'll try to fix it asap)

@woojiq For me it didn't work, but then again, I am relatively new to NixOS, so I am not sure whether it was due to my unstable keyd package, as I am stable Nix with everything else. So to the best of my abilities, I think the application-specific config didn't work. However, I ended solving my problem by rebinding the keys within the application, which was possible in this case. 

But I'd say, definitely look into this before the package/service gets moved to stable. Will look forward to using the service in the future though, for other applications, as it is just a handy tool to have in ones toolbelt.
