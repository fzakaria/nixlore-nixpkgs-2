From: "superherointj" <superherointj@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] nvidia_x11: reorganize latest versions
Date: Wed, 17 Aug 2022 12:43:29 +0000
Message-ID: <186834.c1217960010@nixpkgs.nixlore.dev>
In-Reply-To: <186834@nixpkgs.nixlore.dev>
References: <186834@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/186834#issuecomment-1217960010
X-GitHub-Login: superherointj
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

`ofborg-eval` is failing:
https://gist.github.com/be5d57406e5e3381c3be2c3b34af7b1c

```
nix-env did not evaluate cleanly:
 ["trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86", "trace: warning: Prefer 'nvidia_x11_legacy390' over the 'nvidia_x11' alias on x86"]
```
