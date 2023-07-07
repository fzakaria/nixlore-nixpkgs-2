From: "oxalica" <oxalica@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] sddm: 0.19.0 -> 0.20.0
Date: Fri, 07 Jul 2023 19:37:55 +0000
Message-ID: <239389.c1625978041@nixpkgs.nixlore.dev>
In-Reply-To: <239389@nixpkgs.nixlore.dev>
References: <239389@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/239389#issuecomment-1625978041
X-GitHub-Login: oxalica
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> Iiiinteresting. If we can use Weston here (or maybe even Cage?), that would save us a lot of headache potentially.

I prefer a single common compositor on a system if possible. Wayland compositors handle all GPU driver and input stuff. I'm worrying that if someone has a exotic keyboard and a uncommon nvidia GPU, they may have double headache trying to mess around both, especially when they have different supported devices.
