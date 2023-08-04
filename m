From: "kilianar" <kilianar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] calibre: 6.23.0 -> 6.24.0
Date: Fri, 04 Aug 2023 08:49:38 +0000
Message-ID: <247085.c1665263114@nixpkgs.nixlore.dev>
In-Reply-To: <247085@nixpkgs.nixlore.dev>
References: <247085@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/247085#issuecomment-1665263114
X-GitHub-Login: kilianar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thank you for the update. We depend on the patches from Debian. However, as they haven't released the latest version yet, the patches cannot be found at the specified URLs. The build probably didn't fail because the hash of the patches hasn't been changed, and Nix, therefore, used a cached version of them.
