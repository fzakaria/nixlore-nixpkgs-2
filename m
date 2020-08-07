From: "bcdarwin" <bcdarwin@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vtk: enable qt gui support
Date: Fri, 07 Aug 2020 18:06:59 +0000
Message-ID: <94877.c670642073@nixpkgs.nixlore.dev>
In-Reply-To: <94877@nixpkgs.nixlore.dev>
References: <94877@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/94877#issuecomment-670642073
X-GitHub-Login: bcdarwin
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`nixpkgs-review` succeeds, but `lib/libvtkGUISupportQt-8.2.so.1` is already present in the output of `vtkWithQt5` on master (more generally the results of `find result -name '*GUI*'` are identical), so it seems like this option is already implied by `VTK_Group_Qt` in the current version of VTK?
