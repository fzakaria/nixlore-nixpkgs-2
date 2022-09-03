From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] obs-hyperion: init at 1.0.1
Date: Sat, 03 Sep 2022 23:49:36 +0000
Message-ID: <189521.c1236214640@nixpkgs.nixlore.dev>
In-Reply-To: <189521@nixpkgs.nixlore.dev>
References: <189521@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/189521#issuecomment-1236214640
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Can you add plugin to it's own folder?
`pkgs/applications/video/obs-studio/plugins/obs-hyperion/default.nix`

I plan doing a refactor of plugins eventually. Because when plugins have patches, things get messy.
