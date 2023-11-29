From: "573" <573@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: some gtk3 programs crash when using file picker component when on plasma desktop
Date: Wed, 29 Nov 2023 14:57:45 +0000
Message-ID: <149812.c1832056698@nixpkgs.nixlore.dev>
In-Reply-To: <149812@nixpkgs.nixlore.dev>
References: <149812@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/149812#issuecomment-1832056698
X-GitHub-Login: 573
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Reproducible with simple-scan:

* Run Lxde-Desktop
* Scan something with simple-scan
* Click `save`

File picker is shown and crashes with simple-scan.

Edit(jtojnar): Reported in https://github.com/NixOS/nixpkgs/issues/271991
