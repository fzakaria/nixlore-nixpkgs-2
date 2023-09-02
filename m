From: "sochotnicky" <sochotnicky@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] supersonic: init at 0.5.2
Date: Sat, 02 Sep 2023 21:14:16 +0000
Message-ID: <252989.c1703941771@nixpkgs.nixlore.dev>
In-Reply-To: <252989@nixpkgs.nixlore.dev>
References: <252989@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/252989#issuecomment-1703941771
X-GitHub-Login: sochotnicky
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So unfortunately the underlying library (go-glfw) doesn't seem to support fallback from Wayland to X11. Compiling with Wayland disables X11. So I created 2 versions of this package and made them installable in parallel (with desktop file having a suffix to distinguish them)
