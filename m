From: "collares" <collares@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Sagemath uses wrong path for `three.min.js` when calling plot3d
Date: Tue, 28 Sep 2021 12:05:36 +0000
Message-ID: <139478.c929125064@nixpkgs.nixlore.dev>
In-Reply-To: <139478@nixpkgs.nixlore.dev>
References: <139478@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/139478#issuecomment-929125064
X-GitHub-Login: collares
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Thanks for the bug report. Unfortunately we can't use vanilla three.js because it does not include some exports used by sage (see the README at https://github.com/sagemath/threejs-sage), but it looks like threejs-sage is indeed installed into the wrong directory. I will fix it today.
