From: "kurnevsky" <kurnevsky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] krfb: add missing pipewire dependency
Date: Wed, 12 Jan 2022 09:54:03 +0000
Message-ID: <154723.c1010858250@nixpkgs.nixlore.dev>
In-Reply-To: <154723@nixpkgs.nixlore.dev>
References: <154723@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/154723#issuecomment-1010858250
X-GitHub-Login: kurnevsky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hm, it doesn't build on master with:
```
       > CMake Error at framebuffers/pipewire/CMakeLists.txt:12 (ecm_add_qtwayland_client_protocol):
       >   Unknown CMake command "ecm_add_qtwayland_client_protocol".
```
Any idea why? :)
