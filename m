From: "OPNA2608" <OPNA2608@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 00/12] funkin: init at unstable-2021-04-02
Date: Mon, 19 Apr 2021 16:04:26 +0000
Message-ID: <116800.c822587283@nixpkgs.nixlore.dev>
In-Reply-To: <116800@nixpkgs.nixlore.dev>
References: <116800@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/116800#issuecomment-822587283
X-GitHub-Login: OPNA2608
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@marius851000 I pushed what I got, might need more work to get pretty but it's a start. Hardwires Linux for now, haven't tried on Darwin yet. I've packaged a git commit here, but 0.2.8 is slowly being released so I'll bump the derivation to that once it's on GitHub.

Like you mentioned, `lime` is sorta ugly. I think it includes prebuilt unpatched libraries, I'm unsure if it just copies the appropriate one into the build directory of whatever project depends on `lime` or if it's rebuilt in any way.

I feel like one (or more) of the Haxelib packages added here should propagate the packages that the final game depends on in its wrapping, but I haven't put much thought into that yet. I feel like the entire Haxe infrastructure could use some work in general but I have enough projects to worry about for now :sweat_smile:.
