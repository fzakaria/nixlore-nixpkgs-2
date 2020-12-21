From: "avdv" <avdv@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] bazel: 3.3.1 -> 3.7.2
Date: Mon, 21 Dec 2020 17:50:38 +0000
Message-ID: <105439.c749108701@nixpkgs.nixlore.dev>
In-Reply-To: <105439@nixpkgs.nixlore.dev>
References: <105439@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/105439#issuecomment-749108701
X-GitHub-Login: avdv
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I added a commit on top of the current branch (could be squashed into the former one) upgrading bazel 3.7.1 to 3.7.2. I successfully built bazel_3, tts, python3Packages.tensorflow_2, gvisor, bazel-remote, bazel-watcher and python38Packages.mask-rcnn on NixOS.
