From: "alyssais" <alyssais@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] wayland{.bin,-scanner}: Add a pkg-config file for cross-compilation
Date: Wed, 05 May 2021 20:03:18 +0000
Message-ID: <121726.c832970629@nixpkgs.nixlore.dev>
In-Reply-To: <121726@nixpkgs.nixlore.dev>
References: <121726@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/121726#issuecomment-832970629
X-GitHub-Login: alyssais
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm wondering if it's really worth it to have a seperate wayland-scanner scanner output that just gets the `bin` output.  If I'm understanding correctly, when we just used the full Wayland package as a nativeBuildInput, we wouldn't have had this problem, right?

Wouldn't it be simpler to just go back to using `wayland`?
