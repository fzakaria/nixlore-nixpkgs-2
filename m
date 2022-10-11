From: "K900" <K900@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/8] Plasma 5.26.0, KDE Frameworks 5.99
Date: Tue, 11 Oct 2022 16:04:40 +0000
Message-ID: <191357.c1274934930@nixpkgs.nixlore.dev>
In-Reply-To: <191357@nixpkgs.nixlore.dev>
References: <191357@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/191357#issuecomment-1274934930
X-GitHub-Login: K900
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

One awful thing we could do for kwin is revert https://invent.kde.org/plasma/kwin/-/commit/9a34ebbffc791cbeadc9abafda793ebee654b270, which seems to be a simple cleanup commit, preferably conditionally on old GCC...
