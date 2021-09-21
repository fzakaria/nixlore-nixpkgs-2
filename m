From: "Ma27" <Ma27@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] glm: 0.9.8.5 -> 0.9.9.8
Date: Tue, 21 Sep 2021 17:50:37 +0000
Message-ID: <134913.c924219904@nixpkgs.nixlore.dev>
In-Reply-To: <134913@nixpkgs.nixlore.dev>
References: <134913@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/134913#issuecomment-924219904
X-GitHub-Login: Ma27
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

> But the patch is wrong now because upstream fixed the CMake target name. Before, glm was the target name, now it is glm::glm (which is the right format), and glm is taken as a file name, which results in -lglm added to the linker flags.

Aah, now I get it, thanks for elaborating!
