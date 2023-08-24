From: "dasJ" <dasJ@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: switch-to-configuration tries to stop .mount units and fails
Date: Thu, 24 Aug 2023 07:36:01 +0000
Message-ID: <242737.c1691164022@nixpkgs.nixlore.dev>
In-Reply-To: <242737@nixpkgs.nixlore.dev>
References: <242737@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/242737#issuecomment-1691164022
X-GitHub-Login: dasJ
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Unfortunately, you are correct. I do have a fix in the pipeline though.
#250316 improves the handling of mount units (`systemd.units.mounts`) and I plan to adapt this to fstab mounts as well (`fileSystems`). This is currently being blocked by the fstab parser not having any tests but I plan on writing them. Will keep this issue in mind.
