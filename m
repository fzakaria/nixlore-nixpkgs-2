From: "figsoda" <figsoda@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] javaPackages.compiler.openjdk15: fix eval
Date: Wed, 05 Apr 2023 13:57:04 +0000
Message-ID: <224673.c1497532641@nixpkgs.nixlore.dev>
In-Reply-To: <224673@nixpkgs.nixlore.dev>
References: <224673@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/224673#issuecomment-1497532641
X-GitHub-Login: figsoda
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

just using a string for version would break this line:
>  `pos = builtins.unsafeGetAttrPos "major" version;`

I did it this way to keep it mostly in line with the other openjdk*s
