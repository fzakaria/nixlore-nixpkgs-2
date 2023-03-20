From: "elesiuta" <elesiuta@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] picosnitch: init at 0.12.0
Date: Mon, 20 Mar 2023 05:41:26 +0000
Message-ID: <220761.c1475655872@nixpkgs.nixlore.dev>
In-Reply-To: <220761@nixpkgs.nixlore.dev>
References: <220761@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220761#issuecomment-1475655872
X-GitHub-Login: elesiuta
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for reviewing! I changed the long substituteInPlace to a patch file, and used postPatch instead of postInstall to install the service file. I also grabbed the service file from the source release instead of including it in the .nix file now.
