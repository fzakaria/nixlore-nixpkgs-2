From: "vcunat" <vcunat@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] webkitgtk: Fix bubblewrap opengl-driver path
Date: Mon, 10 May 2021 10:05:25 +0000
Message-ID: <122333.c836503007@nixpkgs.nixlore.dev>
In-Reply-To: <122333@nixpkgs.nixlore.dev>
References: <122333@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122333#issuecomment-836503007
X-GitHub-Login: vcunat
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

When doing this, you might also like to fix the 32-bit case, as the path is different in there?  Ideally by using `addOpenGLRunpath.driverLink` instead of hard-coded `"/run/opengl-driver"`.
