From: "worldofpeace" <worldofpeace@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] [20.09] firefox: enable pipewire+webrtc for wayland users
Date: Tue, 06 Oct 2020 11:07:01 +0000
Message-ID: <99692.c704195982@nixpkgs.nixlore.dev>
In-Reply-To: <99692@nixpkgs.nixlore.dev>
References: <99692@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/99692#issuecomment-704195982
X-GitHub-Login: worldofpeace
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> > This patch is actually being used in more distros than I thought, see https://github.com/emersion/xdg-desktop-portal-wlr/wiki/Screencast-Compatibility#webrtc-aka-firefoxchromium
> 
> Yeah but most of them hide it behind a feature flag and/or only provide a single build for their entire distribution. Here we are trying to allow users to customize the package but didn't bake that into the expression when this patch was added.
> 
> I just pushed [c9c0b90](https://github.com/NixOS/nixpkgs/commit/c9c0b90b62bb863b56a7bdc356d38f7b143f2fa5) to this branch which does the required housekeeping for the added patch. I'll also add this to unstable once we agree on it.

Thanks, it looks good.
