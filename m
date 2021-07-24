From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/79] Pantheon 6.0.2
Date: Sat, 24 Jul 2021 03:02:49 +0000
Message-ID: <130380.c885990998@nixpkgs.nixlore.dev>
In-Reply-To: <130380@nixpkgs.nixlore.dev>
References: <130380@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/130380#issuecomment-885990998
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>Will still be great if anyone can kindly help me improve the upgrade if possible (to be honest I don't know what to do next currently)...

I will use it the next days on my main system and report any issue i find. I can also do a high-level review of the changes. What i have seen so far looked good. @jtojnar can maybe review the GTK/GNOME related stuff.

One security issue i found is that locking does not work. Try to suspend and resume, you are directly on the desktop without typing in your password. It is enabled in the settings.

I also noticed that the dark mode is not applied to non-elementary programs like Remmina (GTK), Kdenlive (Qt), Atom (Electron), Audacity (Wxwidgets). That's probably expected for now and also an upstream issue.
