From: "jtojnar" <jtojnar@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk_9: 9.0.3 -> 9.1.0 (to fix build)
Date: Sat, 07 May 2022 15:13:22 +0000
Message-ID: <170119.c1120225932@nixpkgs.nixlore.dev>
In-Reply-To: <170119@nixpkgs.nixlore.dev>
References: <170119@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/170119#issuecomment-1120225932
X-GitHub-Login: jtojnar
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The includes were fixed in https://gitlab.kitware.com/vtk/vtk/-/commit/e066c3f4fbbfe7470c6207db0fc3f3952db633cb. For now, I suggest just backporting that since it does not seem to break `vtk_9_withQt5`: https://github.com/NixOS/nixpkgs/pull/171958
