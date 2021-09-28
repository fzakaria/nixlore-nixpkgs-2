From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sagemath uses wrong path for `three.min.js` when calling plot3d
Date: Tue, 28 Sep 2021 12:15:03 +0000
Message-ID: <139478.c929137069@nixpkgs.nixlore.dev>
In-Reply-To: <139478@nixpkgs.nixlore.dev>
References: <139478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139478#issuecomment-929137069
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

By the way, the threejs-sage installation directory was changed upstream in https://trac.sagemath.org/ticket/30972, which landed in 9.4. I missed this when updating Sage in #130396.
