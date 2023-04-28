From: "bobby285271" <bobby285271@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Update request: tracker-miners 3.5.1
Date: Fri, 28 Apr 2023 13:57:55 +0000
Message-ID: <228639.c1527610558@nixpkgs.nixlore.dev>
In-Reply-To: <228639@nixpkgs.nixlore.dev>
References: <228639@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/228639#issuecomment-1527610558
X-GitHub-Login: bobby285271
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hmmm now I wonder if their original idea is to check whether the code [compiles](https://mesonbuild.com/Reference-manual_returned_compiler.html#compilercompiles), probably knowing `BTRFS_IOC_INO_LOOKUP` is there is already enough? (I assume they are not supporting < 2.6.34 kernels then I expect all linux should have it?)

It looks like they already has some [run-time check](https://gitlab.gnome.org/GNOME/tracker-miners/-/blob/e7b19f9a6ec4c6e479304c4f2583a1b31dad9752/src/libtracker-miners-common/tracker-file-utils.c#L893).
