From: "FRidh" <FRidh@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/18] kdeApplications: Use latest qt515 by default
Date: Sat, 24 Oct 2020 08:47:54 +0000
Message-ID: <101369.c715882925@nixpkgs.nixlore.dev>
In-Reply-To: <101369@nixpkgs.nixlore.dev>
References: <101369@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/101369#issuecomment-715882925
X-GitHub-Login: FRidh
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Given the similarity between Qt and Python, I think we should take the approach as with Python: put all Qt libraries (KDE frameworks, plasma, ...) in `libsForQt5`. That means e.g. Plasma gets build for all Qt versions. We will have to disable some builds because they will fail, but at least this way you have consistency.
