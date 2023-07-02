From: "greg-hellings" <greg-hellings@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] molecule: init at 4.0.2
Date: Sun, 02 Jul 2023 20:27:47 +0000
Message-ID: <196798.c1616809172@nixpkgs.nixlore.dev>
In-Reply-To: <196798@nixpkgs.nixlore.dev>
References: <196798@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/196798#issuecomment-1616809172
X-GitHub-Login: greg-hellings
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@dawidd6 Molecule does some weird things with file paths and interacting with its plugins that wouldn't behave well in my nixpkg attempts. And upstream only was interested in supporting installations through pip in a virtualenv at that time. I was not willing to dig through the source and maintain patches against it to make it work properly in Nix, especially as Nix and home-manager replaced my personal use for Ansible and Molecule.
