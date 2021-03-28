From: "7c6f434c" <7c6f434c@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/7] quicklispPackages: update, sbcl: 2.0.8 -> 2.1.2, and related stuff
Date: Sun, 28 Mar 2021 21:34:07 +0000
Message-ID: <117892.c808962897@nixpkgs.nixlore.dev>
In-Reply-To: <117892@nixpkgs.nixlore.dev>
References: <117892@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/117892#issuecomment-808962897
X-GitHub-Login: 7c6f434c
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

The number is meaningless, as the files are generated, we just split them unlike the infinite-length generated Node package list files. The large-file-count change is rerunning a generator that has not changed beyond the most minor fixes for a long time.

Also, full rebuild of all lispPackages for SBCL takes less than a medium-sized C++ package, so it's not like it;s a lot of code. And Quicklisp is an ecosystem where application code keeps working across updates with no changes.

I haven't actually changed that part of the generator. Maybe someone did a treewide including generated files. Anyway all the files will be change on any update, Quicklisp version is there in every file.
