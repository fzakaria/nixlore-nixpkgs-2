From: "mvnetbiz" <mvnetbiz@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Boinc crashes on startup,too many levels of symbolic links
Date: Thu, 02 Sep 2021 00:01:43 +0000
Message-ID: <122685.c910925698@nixpkgs.nixlore.dev>
In-Reply-To: <122685@nixpkgs.nixlore.dev>
References: <122685@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122685#issuecomment-910925698
X-GitHub-Login: mvnetbiz
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I think this is could be from a bug with FHSUserEnv and autofs / x-systemd.automount. Do you have any filesystems mounted with those options?
