From: "Pacman99" <Pacman99@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] chatty: init at 0.3.2
Date: Sun, 09 May 2021 20:16:22 +0000
Message-ID: <122373.c835878669@nixpkgs.nixlore.dev>
In-Reply-To: <122373@nixpkgs.nixlore.dev>
References: <122373@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122373#issuecomment-835878669
X-GitHub-Login: Pacman99
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Skimming through the code makes it seem like native matrix support is always used if experimental features are enabled, regarless of whether purple-matrix is installed. But I still have to confirm that.

If thats true, then purple-matrix can just be included by default

>I think overwriting it is the better choice, as people who override the package know which plugins exactly they want.

That makes sense to me
