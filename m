From: "jansol" <jansol@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Dota 2 no longer works on NixOS after nemestice update
Date: Sun, 04 Jul 2021 15:38:40 +0000
Message-ID: <128021.c873613245@nixpkgs.nixlore.dev>
In-Reply-To: <128021@nixpkgs.nixlore.dev>
References: <128021@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/128021#issuecomment-873613245
X-GitHub-Login: jansol
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Sounds like it might be the same problem as #127068 then? From what i've seen in the output from Cloudbuilt (uses OpenGL and runs in proton), it seems it can't find graphics drivers at all. DXVK-backed games fail too but with less useful errors. Native OpenGL-based games seem to work though (Everspace, Shadow of the Tomb Raider).
