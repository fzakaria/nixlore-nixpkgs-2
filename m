From: "wamserma" <wamserma@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] timeshift: init at 21.09.1
Date: Tue, 28 Sep 2021 13:32:14 +0000
Message-ID: <139738.c929213673@nixpkgs.nixlore.dev>
In-Reply-To: <139738@nixpkgs.nixlore.dev>
References: <139738@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/139738#issuecomment-929213673
X-GitHub-Login: wamserma
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@kero0 I can confirm the segfault for the GUI version (`timeshift-gtk`). I'm not sure about the cron service, the startup code merely checks for the presence of a crontab file.
Proper functionality, however, requires cron/cronie.
