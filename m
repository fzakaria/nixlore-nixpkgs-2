From: "hacker1024" <hacker1024@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: =?utf-8?q?Re:_Update_request:_python3Packages.bcrypt_4.0.0_=E2=86=92_4.0.?= =?utf-8?q?1?=
Date: Fri, 17 Mar 2023 00:03:20 +0000
Message-ID: <221492.c1472917124@nixpkgs.nixlore.dev>
In-Reply-To: <221492@nixpkgs.nixlore.dev>
References: <221492@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/221492#issuecomment-1472917124
X-GitHub-Login: hacker1024
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Upon further inspection, the `pyproject.toml` file does appear to be patched correctly, but there are still [unmodified references](https://github.com/home-assistant/core/commit/91c502ae554855980a67218d8924de2fc0af9570) in `homeassistant.egg-info/requires.txt` and `homeassistant/package_constraints.txt`. Maybe those have something to do with it?
