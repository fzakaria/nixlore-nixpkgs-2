From: "lheckemann" <lheckemann@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: element-desktop-1.11.33 crashes on startup with Wayland
Date: Wed, 28 Jun 2023 16:46:08 +0000
Message-ID: <238416.c1611762409@nixpkgs.nixlore.dev>
In-Reply-To: <238416@nixpkgs.nixlore.dev>
References: <238416@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/238416#issuecomment-1611762409
X-GitHub-Login: lheckemann
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just experienced this reliably independent of the power profile on a new machine (which is however identical to the other one...). Running it under strace to try and work out the problem doesn't reproduce it, so +1 on my previous suspicion that it's a race condition :roll_eyes:
