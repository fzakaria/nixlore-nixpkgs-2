From: "Artturin" <Artturin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] bluej: fix gsettings schemas
Date: Tue, 17 Aug 2021 21:04:29 +0000
Message-ID: <134523.c900629145@nixpkgs.nixlore.dev>
In-Reply-To: <134523@nixpkgs.nixlore.dev>
References: <134523@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134523#issuecomment-900629145
X-GitHub-Login: Artturin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

There's no 
```
export XDG_DATA_DIRS='/nix/store/3pysck28p0qc18glf42a4h5iyxb7rncf-gtk+3-3.24.30/share/gsettings-schemas/gtk+3-3.24.30'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
export XDG_DATA_DIRS='/nix/store/iphyhrfl1i027bzb4jvypvsv5rsbz67h-bluej-5.0.1/share'${XDG_DATA_DIRS:+':'}$XDG_DATA_DIRS
```
in the wrapper with the patch i sent
