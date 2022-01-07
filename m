From: "tomfitzhenry" <tomfitzhenry@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calls: 0.3.1 -> 41.1
Date: Fri, 07 Jan 2022 15:14:28 +0000
Message-ID: <136537.c1007486292@nixpkgs.nixlore.dev>
In-Reply-To: <136537@nixpkgs.nixlore.dev>
References: <136537@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/136537#issuecomment-1007486292
X-GitHub-Login: tomfitzhenry
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My terminal is absolutely getting spammed with this message:

> 22:53:53.6067 dconf[147558]: WARNING: failed to commit changes to dconf: GDBus.Error:org.freedesktop.DBus.Error.ServiceUnknown: The name ca.desrt.dconf was not provided by any .service files

I do not see that on x86-64 or my Pinephone.

Are you using `programs.calls.enable = true;`? That sets up the needed dbus service packages.
