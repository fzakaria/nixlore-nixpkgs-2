From: "dukc" <dukc@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: NixOS application are unable to find OpenGL drivers
Date: Sat, 29 Apr 2023 17:37:31 +0000
Message-ID: <93489.c1528835947@nixpkgs.nixlore.dev>
In-Reply-To: <93489@nixpkgs.nixlore.dev>
References: <93489@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/93489#issuecomment-1528835947
X-GitHub-Login: dukc
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

No, sorry, I didn't manage to get Nouveau working.

I did some playing by prefixing application running command with `DRI_PRIME` and `MESA_GL_VERSION_OVERRIDE` flags. I think I got `hwinfo` to claim "nouveau" that way, while Steam still said "amdgpu". Games didn't run faster and sometimes an OS freeze happened so either Nouveau worked very badly for me or I didn't actually fully enable it. The latter explanation is more likely IMO.

Since I'm lazy I haven't actually reported the issue to Mesa.
