From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] libglvnd: 1.6.0 -> 1.7.0
Date: Mon, 02 Oct 2023 10:27:48 +0000
Message-ID: <255024.c1742767979@nixpkgs.nixlore.dev>
In-Reply-To: <255024@nixpkgs.nixlore.dev>
References: <255024@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/255024#issuecomment-1742767979
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The darwin error path is only added in 1.7.0 and in build via meson which we don't use (here yet).  But it's quite possible that the darwin builds aren't useful anyway.  They certainly aren't used as the OpenGL provider by default, contrary to our linux builds.
