From: "ilya-fedin" <ilya-fedin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 12:47:30 +0000
Message-ID: <239389.c1625366436@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625366436
X-GitHub-Login: ilya-fedin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Wait, which change?

The SDDM_INITIAL_VT=7. Without this sddm doesn't work in Wayland/x11-user modes for me.
