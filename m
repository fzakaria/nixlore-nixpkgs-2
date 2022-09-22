From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sgtpuzzles: 20220802 -> 20220913
Date: Thu, 22 Sep 2022 00:24:41 +0000
Message-ID: <191177.c1254361484@nixpkgs.nixlore.dev>
In-Reply-To: <191177@nixpkgs.nixlore.dev>
References: <191177@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191177#issuecomment-1254361484
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

ofborg-eval failed. Per https://gist.github.com/GrahamcOfBorg/f25deda0577ec29fe344ec31119535d3 , it looks like the ofborg-eval failed was due to disk space issues.

> error: creating directory '/nix/store/add-3679506-0/x/pkgs/os-specific/linux/psftools': No space left on device

I'll look into forcing a re-run of ofborg.
