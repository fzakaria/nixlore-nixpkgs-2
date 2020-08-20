From: "primeos" <primeos@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: helm: fails to start with MESA errors
Date: Thu, 20 Aug 2020 11:17:06 +0000
Message-ID: <95806.c677544344@nixpkgs.nixlore.dev>
In-Reply-To: <95806@nixpkgs.nixlore.dev>
References: <95806@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/95806#issuecomment-677544344
X-GitHub-Login: primeos
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Oops, didn't realize that you already replied before my ping. My request was basically only to try to build `helm` without `stdenv = gcc8Stdenv;` (was added in 095f2b9805552b166bdd3d84a9b066efdfdb94c7, most likely because the build was failing) if you have time (that be useful regardless of the crash). I assume that you cannot reproduce the crash because your Mesa version is either older or you don't use the Iris driver (Intel iGPUs).
