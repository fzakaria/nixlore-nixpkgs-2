From: "DeeUnderscore" <DeeUnderscore@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: 23.05: gitea sets `custom/conf/app.ini` as read-only and fails startup
Date: Sat, 03 Jun 2023 23:56:44 +0000
Message-ID: <235442.c1575274515@nixpkgs.nixlore.dev>
In-Reply-To: <235442@nixpkgs.nixlore.dev>
References: <235442@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/235442#issuecomment-1575274515
X-GitHub-Login: DeeUnderscore
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

We could probably have a warning that comes up when `services.gitea.settings.server.LFS_START_SERVER` is set but `services.gitea.lfs.enable` is not. I'm not sure if a straight up assert that fails the build would make sense here, since I can't really imagine why you'd want it this way, but maybe someone has some weird use case.
