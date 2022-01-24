From: "pasqui23" <pasqui23@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos/xdg-portals: add portals to systemPackages
Date: Mon, 24 Jan 2022 12:33:49 +0000
Message-ID: <148344.c1020053119@nixpkgs.nixlore.dev>
In-Reply-To: <148344@nixpkgs.nixlore.dev>
References: <148344@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148344#issuecomment-1020053119
X-GitHub-Login: pasqui23
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On 24/01/22 13:00, jansol ***@***.***> wrote:
> This latest iteration does not seem to work? The joinedPortals env is 
> listed in |XDG_DATA_DIRS| and contains exactly the expected files, but 
> OBS wayland capture does not work. It's probably worth noting 
> joinedPortals is not linked to |/var/run/current-system/sw| whereas the 
> previous solutions were (obviously since they modified 
> |environment.systemPackages|).
> 

Weird,I am trying it staight from the branch and obs works perfectly
https://gitlab.com/pasqui23/my-nixos-conf/-/blob/main/flake.nix#L70
