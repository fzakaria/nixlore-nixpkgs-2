From: "LostAttractor" <LostAttractor@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] gnomeExtensions: Update for GNOME 44
Date: Thu, 13 Apr 2023 08:10:09 +0000
Message-ID: <225381.c1506536873@nixpkgs.nixlore.dev>
In-Reply-To: <225381@nixpkgs.nixlore.dev>
References: <225381@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/225381#issuecomment-1506536873
X-GitHub-Login: LostAttractor
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I have re-run the `update-extensions.py` and force push it.
The existence of patch really makes us irritated, but here we remove the two patch of extensions that are no longer updated. The reason why they are no longer be maintained here is that the functions they provide are already included in GNOME itself, and we have kept extensions for three historical gnome versions. If an extension has not been maintained for such a long time, then I think it probably no longer be maintained anymore.
