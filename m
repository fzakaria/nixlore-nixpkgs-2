From: "Atemu" <Atemu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] linux_xanmod: update latest to 6.0.0
Date: Mon, 10 Oct 2022 12:00:09 +0000
Message-ID: <194545.c1273208130@nixpkgs.nixlore.dev>
In-Reply-To: <194545@nixpkgs.nixlore.dev>
References: <194545@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/194545#issuecomment-1273208130
X-GitHub-Login: Atemu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just noticed that 6.0 breaks wake from suspend on AMDGPU but that's an [upstream issue](https://gitlab.freedesktop.org/drm/amd/-/issues/2164).
