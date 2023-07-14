From: "SebTM" <SebTM@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] vcpkg: init at 2023-08-02
Date: Fri, 14 Jul 2023 11:30:51 +0000
Message-ID: <240543.c1635728411@nixpkgs.nixlore.dev>
In-Reply-To: <240543@nixpkgs.nixlore.dev>
References: <240543@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/240543#issuecomment-1635728411
X-GitHub-Login: SebTM
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> I'll try to push as fast as I can, and it the worst case I'll push it as a package improvement.

Thanks and also for the great start on this :)

Different question regarding this: I'm trying to package the protonmail-bridge frontend which is an own package in the end using vcpkg. I adjusted this file https://github.com/ProtonMail/proton-bridge/blob/master/internal/frontend/bridge-gui/bridge-gui/build.sh so far to get until cmake and starting to build. My issue is that it's unable to resolve sentry even Line 81 where it get's installed runs successfully. Do you have an idea?
