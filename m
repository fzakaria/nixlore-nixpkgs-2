From: "ashkitten" <ashkitten@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: steam: Proton 5.13 does not launch because of steam runtime
Date: Sun, 24 Jan 2021 09:36:12 +0000
Message-ID: <100655.c766318421@nixpkgs.nixlore.dev>
In-Reply-To: <100655@nixpkgs.nixlore.dev>
References: <100655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/100655#issuecomment-766318421
X-GitHub-Login: ashkitten
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

after rebuilding my system, i've determined that https://github.com/LuigiPiucco/nixpkgs/commit/f9f099a62e4ca283276587402fa21621e8169245 is actually the change that breaks steamvr on my machine.

edit: also, after removing this change proton 5.13 still works for me (amdgpu/mesa)
