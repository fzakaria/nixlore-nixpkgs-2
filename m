From: "fadenb" <fadenb@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] virt-manager-qt: Add patch to rename variables
Date: Sat, 10 Oct 2020 19:07:52 +0000
Message-ID: <99383.c706597067@nixpkgs.nixlore.dev>
In-Reply-To: <99383@nixpkgs.nixlore.dev>
References: <99383@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99383#issuecomment-706597067
X-GitHub-Login: fadenb
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> 
> 
> Hmm, I cherry-picked this onto my local `release-20.09` (`/nix/store/q7hfcvk4wjhzv8s885brl98nq43vfr5x-virt-manager-qt-0.71.95`) and `qt-virt-manager` breaks then with the following error:
> 
> ```
> ./result/bin/qt5-virt-manager: symbol lookup error: /nix/store/w70ys9lv4j2h6f3di1jhqyxav8059ywv-qtbase-5.12.7/lib/libQt5DBus.so.5: undefined symbol: _ZN14QMetaCallEventC2EttPFvP7QObjectN11QMetaObject4CallEiPPvEPKS0_iiPiS5_P10QSemaphore, version Qt_5_PRIVATE_API
> ```

Interesting. Will check that out.
Regarding upstream PR: yep, as soon as I find the time ;)
