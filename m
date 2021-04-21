From: "samueldr" <samueldr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] grub2_efi: fix cross-compilation
Date: Wed, 21 Apr 2021 07:01:17 +0000
Message-ID: <119711.c823827741@nixpkgs.nixlore.dev>
In-Reply-To: <119711@nixpkgs.nixlore.dev>
References: <119711@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/119711#issuecomment-823827741
X-GitHub-Login: samueldr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We can go straight to master. GRUB, while it boots the OS, looking like it's at the root, is a pretty leafy package. A total of 23 attributes it affects in Nixpkgs proper. And the iso/sd images are *always* rebuilt anyway, so it's not like it changes anything there :)

Going through staging wouldn't help getting it more tested than going through master.

Though, @delroth, if you feel it has to go through staging for any reason, please say.
