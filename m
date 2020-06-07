From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mesa: Set datadir so that the path to the DriConf defaults is correct
Date: Sun, 07 Jun 2020 19:05:37 +0000
Message-ID: <89657.c640264530@nixpkgs.nixlore.dev>
In-Reply-To: <89657@nixpkgs.nixlore.dev>
References: <89657@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/89657#issuecomment-640264530
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Other than making sure stuff gets found, I don't immediately know if it makes sense to configure any of these impurely (without rebuild).  Theoretically it's a difference whether you use your OS settings (`/run/opengl-driver`) or the settings that the particular closure built with.
