From: "tfmoraes" <tfmoraes@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] Add scipy and pyyaml to FreeCAD, fix vtk8 build on gcc10
Date: Tue, 05 Jan 2021 19:23:10 +0000
Message-ID: <108424.c754846106@nixpkgs.nixlore.dev>
In-Reply-To: <108424@nixpkgs.nixlore.dev>
References: <108424@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/108424#issuecomment-754846106
X-GitHub-Login: tfmoraes
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@lheckemann the Qt5.15 patch is already in VTK but there is not a  VTK8 release with that https://gitlab.kitware.com/vtk/vtk/-/merge_requests/6943, maybe it's better to use this patch instead of the Gentoo one, the link is https://gitlab.kitware.com/vtk/vtk/-/merge_requests/6943.diff
