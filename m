From: "bryanasdev000" <bryanasdev000@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: add muc_max_occupants and muc_access_whitelist to prosody or jitsi
Date: Tue, 26 Oct 2021 03:01:24 +0000
Message-ID: <123653.c951513508@nixpkgs.nixlore.dev>
In-Reply-To: <123653@nixpkgs.nixlore.dev>
References: <123653@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/123653#issuecomment-951513508
X-GitHub-Login: bryanasdev000
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Current we do not expose any Prosody configuration, all is defined dynamic at https://github.com/NixOS/nixpkgs/blob/nixos-21.05/nixos/modules/services/web-apps/jitsi-meet.nix#L157, for this we're going to need to add a few options to configure Prosody, also we need to make sure that these plugins is available as part of Jitsi base plugins.

I can take a look as soon as I have some free time as I have some XP with Jitsi.
