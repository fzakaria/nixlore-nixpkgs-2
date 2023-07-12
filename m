From: "dufresnep" <dufresnep@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] boswars: init at 2.8
Date: Wed, 12 Jul 2023 07:44:52 +0000
Message-ID: <242488.c1632013248@nixpkgs.nixlore.dev>
In-Reply-To: <242488@nixpkgs.nixlore.dev>
References: <242488@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/242488#issuecomment-1632013248
X-GitHub-Login: dufresnep
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

You might consider erasing boswars/engine/tolua/tolua.cpp and regenerate it with boswars/engine/tolua/runtolua.sh after adding toluapp as a dependency. I think it would be preferable, but I can imagine situations where the project might have "fix" a problem with tolua by manually editing something in tolua.cpp. [I guess it is good to know  if it is the case].
