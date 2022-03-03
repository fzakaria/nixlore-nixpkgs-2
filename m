From: "tobiasBora" <tobiasBora@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/5] blender: 2.93.5 -> 3.0.0, keep old as blender_2_93, refactor, support wayland
Date: Thu, 03 Mar 2022 12:38:36 +0000
Message-ID: <148550.c1058001523@nixpkgs.nixlore.dev>
In-Reply-To: <148550@nixpkgs.nixlore.dev>
References: <148550@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148550#issuecomment-1058001523
X-GitHub-Login: tobiasBora
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

For people wanting to use blender 3.0 without waiting for this PR to be merged, you can also simply use the bin provided by the blender project and run (after uncompressing the `.tar.gz` file) it into `steam-run`, it runs fine for what I have tried:
```
$ steam-run ./blender
```
Of course, I can't wait to see this PR officially merged.

--EDIT--
Also, I tried this PR, it does compile but it does not provide any `.desktop` file yet (unless I missed something)
