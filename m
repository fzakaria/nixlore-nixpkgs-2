From: "LunNova" <LunNova@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] lutris: set unshareIpc and unsharePid to false
Date: Sat, 29 Oct 2022 03:45:39 +0000
Message-ID: <198384.c1295715222@nixpkgs.nixlore.dev>
In-Reply-To: <198384@nixpkgs.nixlore.dev>
References: <198384@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198384#issuecomment-1295715222
X-GitHub-Login: LunNova
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@jonringer you suggested changing it globally rather than just for lutris however I'm a bit worried it's too close to the release to change the defaults for buildFHSUserEnv and safer to copy the steam fix to lutris.

Thoughts?
