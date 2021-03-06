From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libsForQt5.mauikit: init at 1.2.1
Date: Sat, 06 Mar 2021 15:17:45 +0000
Message-ID: <115242.c791970305@nixpkgs.nixlore.dev>
In-Reply-To: <115242@nixpkgs.nixlore.dev>
References: <115242@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115242#issuecomment-791970305
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Should I fetch the source from https://download.kde.org/stable/maui/ instead?

I think either is fine.

> Should I include all dependencies listed at https://invent.kde.org/maui/index-fm#dependencies even though it builds and runs fine without?

Maybe some of these are propagated already?

> Should I put stuff like kirigami2 in mauikit's propagatedBuildInputs?

Why? Mauikit apparently does not need it itself, so it should not be an input for itself.
