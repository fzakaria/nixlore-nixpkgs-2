From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] diffoscope: fix build
Date: Sun, 23 May 2021 17:44:51 +0000
Message-ID: <124175.c846599486@nixpkgs.nixlore.dev>
In-Reply-To: <124175@nixpkgs.nixlore.dev>
References: <124175@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/124175#issuecomment-846599486
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't think so. According to Hydra, `ffmpeg` wasn't updated in the time window where the build started to fail. However this also looks more like output from `diffoscope` itself. Maybe we've changed e.g. some formatting library in our python set?
