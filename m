From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Xorg fails to start in newer NixOS (>= 21.05) on a machine with a broken display and an external screen
Date: Tue, 31 Aug 2021 06:37:12 +0000
Message-ID: <136138.c908942951@nixpkgs.nixlore.dev>
In-Reply-To: <136138@nixpkgs.nixlore.dev>
References: <136138@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/136138#issuecomment-908942951
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could you set `videoDrivers` to `mkForce ["modesetting"];`  ? (From this I mainly expect Xorg logs).

Also, it is strange that installed and live USB versions do a first switch to different FB console resolutions. Maybe post your configuration?
