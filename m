From: "wirew0rm" <wirew0rm@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/3] scenebuilder: init at 15.0.1 + scenic-view: init at 11.0.2
Date: Sat, 23 Jan 2021 16:53:08 +0000
Message-ID: <110398.c766140331@nixpkgs.nixlore.dev>
In-Reply-To: <110398@nixpkgs.nixlore.dev>
References: <110398@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/110398#issuecomment-766140331
X-GitHub-Login: wirew0rm
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@SuperSandro2000 Thank you for your feedback, I hope I addressed all your points. I also renamed the scenicview derivation to scenic-view to be the same as the github repo and the package name and removed the gradle `-x tests` flag excluding tests which is not necessary for scenic-view, but scenebuilder won't build without it.

@FRidh @jonringer please excuse the erroneous review requests, i accidentally pushed a non related commit and it seems I cannot undo the request. Sorry for the noise.
