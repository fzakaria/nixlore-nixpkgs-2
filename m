From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] qtwayland: declare proper `app_id` for wrapped executables
Date: Sun, 02 Jan 2022 09:50:31 +0000
Message-ID: <150262.c1003689806@nixpkgs.nixlore.dev>
In-Reply-To: <150262@nixpkgs.nixlore.dev>
References: <150262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/150262#issuecomment-1003689806
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> My suggestion was more about starting to think about that, but yes.

Fair. As soon as this is merged, I'd open an issue to keep track of this.

While the patch works fine for me, I'm only using a hand full of QT applications (most notably pinentry-qt where I *really* want a floating in sway), but I'm not sure if this could cause unexpected issues for e.g. KDE/Plasma users (cc @NixOS/qt-kde for a review).
