From: "austinbutler" <austinbutler@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nomachine-client: 6.12.3 -> 7.0.211
Date: Wed, 27 Jan 2021 06:11:51 +0000
Message-ID: <110632.rc565051704@nixpkgs.nixlore.dev>
In-Reply-To: <110632.patch.00138204d098@nixpkgs.nixlore.dev>
References: <110632@nixpkgs.nixlore.dev> <110632.patch.00138204d098@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110632#discussion_r565051704
X-GitHub-Login: austinbutler
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> diff --git a/pkgs/tools/admin/nomachine-client/default.nix b/pkgs/tools/admin/nomachine-client/default.nix
> @@ -17,26 +17,29 @@ in
>              "https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz"
>              "https://web.archive.org/web/https://download.nomachine.com/download/${versionMajor}/Linux/nomachine_${version}_${versionBuild_x86_64}_x86_64.tar.gz"

@talyz do you manually submit these to archive.org? I tried it out and failed to archive with a 503 error. I think I got the right URL...

https://web.archive.org/save/https://download.nomachine.com/download/7.0/Linux/nomachine_7.0.211_4_x86_64.tar.gz
