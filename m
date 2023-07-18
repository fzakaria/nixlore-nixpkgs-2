From: "teto" <teto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nextcloud.generate.sh: update script
Date: Tue, 18 Jul 2023 12:33:36 +0000
Message-ID: <244057.c1640128428@nixpkgs.nixlore.dev>
In-Reply-To: <244057@nixpkgs.nixlore.dev>
References: <244057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/244057#issuecomment-1640128428
X-GitHub-Login: teto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I would say this is a more robust approach as it makes sure everyone uses the same tools installed from the same nixpgs. As it stands if you dont have jq in PATH, the script fails. 

What I would like to is to run nc4nix in parallels for the different nextcloud package sets. I suppose I could run a for loop and update NEXTCLOUD_VERSIONS to contain only one version each time but this feels hackish.
