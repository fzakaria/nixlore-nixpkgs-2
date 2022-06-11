From: "Elinvention" <Elinvention@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] [Backport release-22.05] mangohud: 0.6.5 -> 0.6.7-1
Date: Sat, 11 Jun 2022 13:54:27 +0000
Message-ID: <174822.c1152931943@nixpkgs.nixlore.dev>
In-Reply-To: <174822@nixpkgs.nixlore.dev>
References: <174822@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/174822#issuecomment-1152931943
X-GitHub-Login: Elinvention
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I didn't try mangohud 0.6.7, but 0.6.5 is completely broken for OpenGL applications, even with `mangohud glxgears` I get `can't get dlopen()`. With Steam, mangohud 0.6.5 is also broken, both OpenGL and VK games. If 0.6.7 fixes the situation outside Steam, I think this should be merged as an improvement over the previous version.
