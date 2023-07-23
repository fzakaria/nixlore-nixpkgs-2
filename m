From: "emilytrau" <emilytrau@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Build failure: qt6.qtwebengine (darwin)
Date: Sun, 23 Jul 2023 01:20:32 +0000
Message-ID: <244151.c1646716595@nixpkgs.nixlore.dev>
In-Reply-To: <244151@nixpkgs.nixlore.dev>
References: <244151@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/244151#issuecomment-1646716595
X-GitHub-Login: emilytrau
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Could this be related to #239331? I attempted a test with reverting e0d2053b87da7184b60256bae136c4c54a53a3d9 and letting the rebuild run overnight but failed on an unrelated glib build error.
