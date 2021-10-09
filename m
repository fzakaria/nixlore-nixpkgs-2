From: "WolfangAukang" <WolfangAukang@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: RFP: Video DownloadHelper Companion App (vdhcoapp)
Date: Sat, 09 Oct 2021 19:25:14 +0000
Message-ID: <112046.c939350044@nixpkgs.nixlore.dev>
In-Reply-To: <112046@nixpkgs.nixlore.dev>
References: <112046@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/112046#issuecomment-939350044
X-GitHub-Login: WolfangAukang
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Just in case, I've found this one [here](https://github.com/sigprof/nur-packages/blob/1df14af8abfe29a983e6832651547cc4112b4e39/pkgs/vdhcoapp/default.nix) which is way more advanced in building it. It even uses a patch to avoid using pkg (which was the issue I was having earlier). Plus, it is kind of similar to the way it is built on the AUR. The only thing is that I'm not able to build it as it is (copying and pasting it into `nixpkgs`), so I need to see the code first and then check what can be adapted.

I'd rather use this as a guide. I had already overwritten the `default.nix` I was using from source with the deb one.
