From: "WesleyAC" <WesleyAC@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: pulseaudio: Cannot connect to system-wide pulseaudio after activating new NixOS system configuration
Date: Thu, 13 Oct 2022 19:57:54 +0000
Message-ID: <114399.c1278114070@nixpkgs.nixlore.dev>
In-Reply-To: <114399@nixpkgs.nixlore.dev>
References: <114399@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/114399#issuecomment-1278114070
X-GitHub-Login: WesleyAC
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

indeed, `users.users.pulse = { homeMode = "755"; };` seems to work.
