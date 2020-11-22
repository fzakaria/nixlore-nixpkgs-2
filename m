From: "iblech" <iblech@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Please add the packages group `agdaPackages.*`
Date: Sun, 22 Nov 2020 21:13:28 +0000
Message-ID: <102630.c731848041@nixpkgs.nixlore.dev>
In-Reply-To: <102630@nixpkgs.nixlore.dev>
References: <102630@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102630#issuecomment-731848041
X-GitHub-Login: iblech
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

To add to veprbl's comment, for instance (for providing the [Agdapad](https://agdapad.quasicoherent.io/)) I use the following:

    environment.systemPackages = [ ... (pkgs.agda.withPackages (p: [ p.standard-library p.cubical p.agda-categories ])) ... ];
