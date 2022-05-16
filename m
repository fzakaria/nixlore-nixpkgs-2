From: "abathur" <abathur@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: generate metadata for mapping makeWrapper, makeBinaryWrapper, etc. to wrapped executables
Date: Mon, 16 May 2022 17:29:15 +0000
Message-ID: <173289.c1127943400@nixpkgs.nixlore.dev>
In-Reply-To: <173289@nixpkgs.nixlore.dev>
References: <173289@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/173289#issuecomment-1127943400
X-GitHub-Login: abathur
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I don't want resholve's exact needs here to dictate too much about the detail/format because it wouldn't surprise me if there are other good uses for the information. But, for reference, here's the format I'm generating already:

```console
$ cat /nix/store/p7k9d0ynrjcvy28b26n8r3bpqiblv3hh-git-2.35.1-binlore/wrappers
/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/git-add--interactive:/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/.git-add--interactive-wrapped
/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/git-archimport:/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/.git-archimport-wrapped
/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/git-cvsexportcommit:/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/.git-cvsexportcommit-wrapped
/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/git-cvsimport:/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/.git-cvsimport-wrapped
/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/git-instaweb:/nix/store/6p94zhcbnjdcwc6nc58yy2q8s1ppk2sx-git-2.35.1/libexec/git-core/.git-instaweb-wrapped
```

I'm not sure if it makes sense to distinguish binary and shell wrappers. I don't think resholve needs it. May be moot if you anticipate binary wrappers to reach parity and makeWrapper to get aliased to makeBinaryWrapper?
