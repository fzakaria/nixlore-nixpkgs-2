From: "SFrijters" <SFrijters@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: wineWowPackages.staging fails to build
Date: Sun, 01 May 2022 12:11:01 +0000
Message-ID: <170946.c1114219404@nixpkgs.nixlore.dev>
In-Reply-To: <170946@nixpkgs.nixlore.dev>
References: <170946@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/170946#issuecomment-1114219404
X-GitHub-Login: SFrijters
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

So e9cfdc6b77fefd77ed04a7eb3e3e0796dfca270c is fine, but e2d150f6b17175c16b8bfeb452790efb1170bf44 has issues (see above). @lovesegfault any idea what might be going on? Testing this one commit took another 12+ hours so brute-forcing bisecting to when the mingw error changes to a wine error  it is not a good option for me.
