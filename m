From: "huantianad" <huantianad@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: UnityHub new 3.0 package change
Date: Thu, 04 Aug 2022 01:24:50 +0000
Message-ID: <176783.c1204654490@nixpkgs.nixlore.dev>
In-Reply-To: <176783@nixpkgs.nixlore.dev>
References: <176783@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/176783#issuecomment-1204654490
X-GitHub-Login: huantianad
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Finally, got it working. It boots up and I can install everything properly. The remaining issue is that hub-installed versions of Unity aren't patched so the hub fails to launch them. It seems that since the previous version used appimages, the library paths were passed to the editor as well as the hub, but I'm not sure how to do it with this. Do I need `buildFHSUserEnv`? I'll try that but I'm not sure if there's a more optimal solution.
