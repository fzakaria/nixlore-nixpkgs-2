From: "Alderaeney" <Alderaeney@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nvidia prime offload does not seem to work with wayland
Date: Tue, 09 Feb 2021 17:08:01 +0000
Message-ID: <90152.c776092891@nixpkgs.nixlore.dev>
In-Reply-To: <90152@nixpkgs.nixlore.dev>
References: <90152@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/90152#issuecomment-776092891
X-GitHub-Login: Alderaeney
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@ishan9299 This is the same exact error that happens to me and that I've found in my journalctl on #98942, I've tried a lot of different configurations but I've been unable to find how to make it work.
On the other hand, replacing it with lightdm makes it work on GNOME at the expense of some functionality like blocking the screen, I've haven't tested to install GDM but defaulting to lightdm just to make these things work.
