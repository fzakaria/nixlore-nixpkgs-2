From: "rycee" <rycee@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nixos-option: init at <unversioned>
Date: Sat, 10 Jul 2021 07:43:33 +0000
Message-ID: <129696.c877589182@nixpkgs.nixlore.dev>
In-Reply-To: <129696@nixpkgs.nixlore.dev>
References: <129696@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/129696#issuecomment-877589182
X-GitHub-Login: rycee
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marsam This is because you pull in Home Manager, which depends on nixos-option. I don't think it should break nix-darwin as such.

In any case, Home Manager has been updated to use the package if available. If you do an update I believe it should be build now.
