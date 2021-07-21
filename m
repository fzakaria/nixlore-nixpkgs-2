From: "bobhenkel" <bobhenkel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Mouse stops working when vmware guest is enabled
Date: Wed, 21 Jul 2021 04:54:53 +0000
Message-ID: <102388.c883887402@nixpkgs.nixlore.dev>
In-Reply-To: <102388@nixpkgs.nixlore.dev>
References: <102388@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102388#issuecomment-883887402
X-GitHub-Login: bobhenkel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kjeremy Thank you it works! This will be great to have.  This might be a silly question, but is open-vm-tools 11.3.0 required for this to work?  I didn't have time to try 11.2.5 on the stable channel.  

For anyone reading this the name value is MOUSE_PS2_VMMOUSE, might save you one failed kernel build before you figure it out.  Here's my nix config that I used to allow non-root user to use the mouse in Xorg running on vmware fushion on MacOS -> https://gist.github.com/bobhenkel/fdd87fe38a60a38e8367722ac88db70d#file-configuration-issue-fixed-nix.  This config was a "get it to work" attempt with no regard to what the ramifications of how I went about it.  My next step is to figure out what it all really means and see if I went about it correctly.
