From: "willcohen" <willcohen@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] llvmPackages_16: 16.0.1 -> 16.0.5
Date: Fri, 02 Jun 2023 16:23:23 +0000
Message-ID: <235219.c1574005931@nixpkgs.nixlore.dev>
In-Reply-To: <235219@nixpkgs.nixlore.dev>
References: <235219@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/235219#issuecomment-1574005931
X-GitHub-Login: willcohen
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Bumping to 16.0.5, which was just released and will be the final point release on the 16 branch. This will unblock #235216 once landed.

Also, retargeting to `staging-next` to try to catch the #235556 train. Could also retarget to master, but it'd be good to unbreak what's a little broken with emscripten 3.1.39 on staging-next.
