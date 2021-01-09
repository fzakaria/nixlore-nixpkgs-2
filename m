From: "ghost" <ghost@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: systemd crashed: unable to suspend/shutdown
Date: Sat, 09 Jan 2021 08:11:26 +0000
Message-ID: <108746.c757114457@nixpkgs.nixlore.dev>
In-Reply-To: <108746@nixpkgs.nixlore.dev>
References: <108746@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/108746#issuecomment-757114457
X-GitHub-Login: ghost
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I'm a bit confused: On fedi you said this happened with systemd 247. First: What version of 247? 247.1? 247.2?
Then, you referenced two nixpkgs commit hashes, but both of these have systemd 246.6:

```
[pbb@regolith:~/proj/nixpkgs]$ git checkout a3a3dda3bac
HEAD is now at a3a3dda3bac Merge pull request #107310 from sternenseemann/gitit-20.09-jailbreak

[pbb@regolith:~/proj/nixpkgs]$ nix-build -A systemd
/nix/store/lqv1qn0r19kzc9hhibj8k667049196wr-systemd-246.6

[pbb@regolith:~/proj/nixpkgs]$ git checkout 173696f216f
error: pathspec '173696f216f' did not match any file(s) known to git

[pbb@regolith:~/proj/nixpkgs]$ nix-build -A systemd
/nix/store/lqv1qn0r19kzc9hhibj8k667049196wr-systemd-246.6

[pbb@regolith:~/proj/nixpkgs]$
```

Can you please clarify what nixpkgs checkout and/or systemd version this system was running?
