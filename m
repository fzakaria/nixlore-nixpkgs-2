From: "nrdxp" <nrdxp@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/9] pyqt6: init at 6.3.1
Date: Fri, 24 Jun 2022 23:01:48 +0000
Message-ID: <177530.c1166054615@nixpkgs.nixlore.dev>
In-Reply-To: <177530@nixpkgs.nixlore.dev>
References: <177530@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/177530#issuecomment-1166054615
X-GitHub-Login: nrdxp
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> → added qtwayland to buildInputs of pyqt6 and pyqt6-webengine

Unfortunately that doesn't seem to work:
```
16:00:40 WARNING: Could not find the Qt platform plugin "wayland" in ""
16:00:40 CRITICAL: This application failed to start because no Qt platform plugin could be initialized. Reinstalling the application may fix this problem.
```
