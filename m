From: "busti" <busti@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: MESA-LOADER: failed to open $driver
Date: Thu, 16 Jun 2022 07:34:31 +0000
Message-ID: <94315.c1157334039@nixpkgs.nixlore.dev>
In-Reply-To: <94315@nixpkgs.nixlore.dev>
References: <94315@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/94315#issuecomment-1157334039
X-GitHub-Login: busti
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am suffering from a very similar problem on intel where running `glxinfo` just yields:  
```
name of display: :0
Error: couldn't find RGB GLX visual or fbconfig
```

What brought me here is that this issue was linked in this thread https://discourse.nixos.org/t/opengl-unusable-on-my-machine/8192/4?u=busti  
The linked comment contains a command which makes glxinfo work on my machine:  
```
nix run -f channel:nixos-unstable glxinfo
```

So my assumption is that I am having the same problem as the one described in this issue.  
Problem is, the fix mentioned above does not work anymore. Is there any new workaround?
