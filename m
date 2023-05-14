From: "dit7ya" <dit7ya@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] moon: v1.5.1
Date: Sun, 14 May 2023 07:29:56 +0000
Message-ID: <229867.c1546830078@nixpkgs.nixlore.dev>
In-Reply-To: <229867@nixpkgs.nixlore.dev>
References: <229867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/229867#issuecomment-1546830078
X-GitHub-Login: dit7ya
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am talking about the nodejs binary that moon uses to do anything. 

I just looked up and seems now they support the system node available on PATH. 

https://moonrepo.dev/docs/setup-toolchain#configuring-nodejs

>By default, the language will execute tasks using the global node binary available on PATH. While this works, we suggest using our toolchain that will download, install, and execute tasks with the same version of Node.js across all machines. To enable the toolchain, simply define the version with [node.version](https://moonrepo.dev/docs/config/toolchain#version).
