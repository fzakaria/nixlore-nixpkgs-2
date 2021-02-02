From: "svanderburg" <svanderburg@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nodePackages: regenerate with node2nix 1.9.0
Date: Tue, 02 Feb 2021 21:11:45 +0000
Message-ID: <110813.c771990326@nixpkgs.nixlore.dev>
In-Reply-To: <110813@nixpkgs.nixlore.dev>
References: <110813@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110813#issuecomment-771990326
X-GitHub-Login: svanderburg
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@turboMaCk I also briefly checked the other two packages that did not build, but they fail because some tool (that has an NPM package as a dependency) in the build process fails, with a segfault. 

Although I can't be 100% sure, I think it's very unlikely that it was caused by an NPM dependency upgrade. It looks like `sage` (a project that is compiled with `gcc`) segfaults.
