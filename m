From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] plausible: init at 1.3.0
Date: Mon, 12 Jul 2021 21:07:09 +0000
Message-ID: <124055.c878595806@nixpkgs.nixlore.dev>
In-Reply-To: <124055@nixpkgs.nixlore.dev>
References: <124055@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124055#issuecomment-878595806
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm not sure right now, but IIRC it was sufficient to set e.g. `SupplementaryGroups` and make the secret readable by some sort of dedicated group (which is also the default approach used by e.g. deployment.keys of `nixops` or `sops-nix`). If you're having problems with this, I can check e.g. tomorrow :)
