From: "samuela" <samuela@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] python3Packages.tensorflow-bin: relax protobuf, tensorboard version constraints to fix build
Date: Fri, 28 Oct 2022 19:00:15 +0000
Message-ID: <198321.c1295350097@nixpkgs.nixlore.dev>
In-Reply-To: <198321@nixpkgs.nixlore.dev>
References: <198321@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/198321#issuecomment-1295350097
X-GitHub-Login: samuela
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just found that there is a `pythonRemoveDeps` option as well, but I'm not able to get either `pythonRelaxDeps` nor `pythonRemoveDeps` to work with `format = "wheel";`. Is this not a supported pattern or should I file a bug report?
