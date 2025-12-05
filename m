From: "ccalhoun1999" <ccalhoun1999@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UE5 (Unreal Engine 5 Game Engine)
Date: Fri, 05 Dec 2025 05:47:22 +0000
Message-ID: <124963.c3615406675@nixpkgs.nixlore.dev>
In-Reply-To: <124963@nixpkgs.nixlore.dev>
References: <124963@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/124963#issuecomment-3615406675
X-GitHub-Login: ccalhoun1999
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

If you are using ue 5.7 in wayland that's probably the source of most of your issues. Supposedly they don't spawn windows with proper window types so wayland struggles (for example you can't drag and drop blueprint nodes).
