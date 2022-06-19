From: "7FM" <7FM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: OctoPrint: Restoring from backup not working
Date: Sun, 19 Jun 2022 12:29:42 +0000
Message-ID: <116473.c1159712349@nixpkgs.nixlore.dev>
In-Reply-To: <116473@nixpkgs.nixlore.dev>
References: <116473@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/116473#issuecomment-1159712349
X-GitHub-Login: 7FM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> regarding the restarting issue: one might be able to employ something like this https://superuser.com/questions/1171751/restart-systemd-service-automatically-whenever-a-directory-changes-any-file-ins by setting `serverRestartCommand` to something like `touch /var/lib/octoprint/restart`. I will give it a try and report back :)

It works! :D (c.f. https://github.com/7FM/nixpkgs/commit/6f6346ee8506055cc12288680365d1fb21b70b0f)
