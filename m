From: "chpio" <chpio@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: system.autoUpgrade: run when shutting down
Date: Tue, 24 Nov 2020 09:50:45 +0000
Message-ID: <102745.c732784061@nixpkgs.nixlore.dev>
In-Reply-To: <102745@nixpkgs.nixlore.dev>
References: <102745@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/102745#issuecomment-732784061
X-GitHub-Login: chpio
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

definitely +1 for this. nixGc and autoUpgrade are set to run at 3-4 oclock in the night, a time my pc is **never** on.

I would prefer the systemds `Persistent` config, and running those scripts in the background, but any way of getting them to run reliably would be welcomed by me.

----

just made it run at a more sane (for a pc) time.
