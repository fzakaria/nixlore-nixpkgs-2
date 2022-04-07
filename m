From: "felschr" <felschr@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glsl-language-server: init at 0.3.7
Date: Thu, 07 Apr 2022 12:03:48 +0000
Message-ID: <166796.c1091651312@nixpkgs.nixlore.dev>
In-Reply-To: <166796@nixpkgs.nixlore.dev>
References: <166796@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/166796#issuecomment-1091651312
X-GitHub-Login: felschr
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I've now replaced `externals/mongoose` with the sources of the latest v6 release of mongoose.
This at least gives us a newer mongoose release which isn't affected by #90895 any more.
Using v7 causes a build error, though.
Looks like there are some other vulnerabilities in the v6.18 release:
https://repology.org/project/mongoose-web-server/cves?version=6.18
