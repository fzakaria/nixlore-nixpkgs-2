From: "davidak" <davidak@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] goverlay: init at 0.5.1
Date: Sat, 01 May 2021 23:48:00 +0000
Message-ID: <121422.c830710419@nixpkgs.nixlore.dev>
In-Reply-To: <121422@nixpkgs.nixlore.dev>
References: <121422@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121422#issuecomment-830710419
X-GitHub-Login: davidak
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

>It's likely a problem with Pantheon / the Qt theme you have enabled. It looks like they try to force the fusion style in the .desktop file, but it doesn't seem to apply confused. 

of course it does not apply. i started it from terminal in the nixpkgs-review shell. when i run `goverlay --style fusion` there, it looks like when i start it from the menu. so, that's fine

>Are you using home-manager? If you are then ~/.profile will be read only, so the global enable options won't work. 

yes. so, we need a home-manager option to enable it :D
