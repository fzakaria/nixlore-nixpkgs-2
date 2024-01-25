From: "ShalokShalom" <ShalokShalom@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Plasma: Install Discover by default
Date: Thu, 25 Jan 2024 13:38:16 +0000
Message-ID: <107988.c1910239132@nixpkgs.nixlore.dev>
In-Reply-To: <107988@nixpkgs.nixlore.dev>
References: <107988@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107988#issuecomment-1910239132
X-GitHub-Login: ShalokShalom
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Maybe it would be a good idea to include it as an option in the GUI Installer same way as the allowUnfree is, with warning that it can be used to install flatpak but cant be used to install regular packages

Generally, I like that idea. Still, I think Discover is a broken mess, that has never really worked for me for an extended period of time (or even shortly) 

I dont know, if we should propagade not only such an unreliable option, but something that is essentially an inferior design solution to NixOS. 

I do see that some packages may be available due to Flatpaks, who are not available in the NixOS repos.

Although these cases are rare, and the issues with Discover in general and also Flatpak in specific (particulary in combination/confusion with the NixOS structure) seems not worth it. 

But if something like that has to be part of the ISO, its for sure better to have this an opt-in solution.

And with an appropriately clear explaination about the potential conflict.
