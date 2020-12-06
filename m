From: "ttuegel" <ttuegel@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/36] Plasma 5.20
Date: Sun, 06 Dec 2020 02:42:01 +0000
Message-ID: <104810.c739445978@nixpkgs.nixlore.dev>
In-Reply-To: <104810@nixpkgs.nixlore.dev>
References: <104810@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/104810#issuecomment-739445978
X-GitHub-Login: ttuegel
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have marked all the updated packages which are broken with Qt < 5.15. However, this breaks a number of other packages which depend on KDE Frameworks, that are pinned to older versions of Qt. We need to investigate these failures, at least:

- [x] `calligra`
- [x] `digikam`
- [x] `digikam5`
- [x] `i-score`
- [x] `kdeApplications.konqueror`
- [x] `kdeApplications.rocs`
- [x] `kdevelop`
- [x] `lxqt.lxqt-config`
- [x] `trojita`
- [x] `wacomtablet`
- [x] `zanshin`

I haven't investigated at all, so some of these may be marked broken already. For those, nothing else needs to be done.

In the meantime, I will start testing Plasma, too.
