From: "JonathanBrouwer" <JonathanBrouwer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Kate doesn't ask for privileged escalation when editing a file owned by root
Date: Fri, 01 Mar 2024 10:04:56 +0000
Message-ID: <176409.c1972888887@nixpkgs.nixlore.dev>
In-Reply-To: <176409@nixpkgs.nixlore.dev>
References: <176409@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176409#issuecomment-1972888887
X-GitHub-Login: JonathanBrouwer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From looking at the CMakeLists, ENABLE_KAUTH should be on `if NOT WIN32`. 

I'm also encountering this bug and tried figuring out what is causing this but haven't made any progress yet.

Running KDE 6 on nix unstable
