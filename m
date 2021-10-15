From: "rembo10" <rembo10@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_[PATCH_0/1]_sickgear:_0.24.15_=E2=86=92_0.25.11?=
Date: Fri, 15 Oct 2021 00:06:15 +0000
Message-ID: <141654.c943853171@nixpkgs.nixlore.dev>
In-Reply-To: <141654@nixpkgs.nixlore.dev>
References: <141654@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/141654#issuecomment-943853171
X-GitHub-Login: rembo10
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Changing the ExecStart in the service from `${sickbeard}/SickBeard.py` to `${sickbeard}/bin/${sickbeard.pname}`

I think will fix it (sickrage, for example, no longer ships the SickBeard.py file).... so I think this is the best solution? But I'm not 100% sure
