From: "mweinelt" <mweinelt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] meerk40t: init at 0.8.0031
Date: Mon, 12 Sep 2022 12:26:22 +0000
Message-ID: <190587.c1243666220@nixpkgs.nixlore.dev>
In-Reply-To: <190587@nixpkgs.nixlore.dev>
References: <190587@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/190587#issuecomment-1243666220
X-GitHub-Login: mweinelt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Looks like it is unhappy with wxWidgets 4.1, I can try downgrading to 4.0 in a moment. Meerk40t says it wants `wxPython>=4.0`, so if this works this is a bug we should report upstream.

https://github.com/meerk40t/meerk40t/blob/0.7.7001/setup.py#L7

Also interestsing, that it references `/build` there.
