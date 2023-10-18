From: "glennpratt" <glennpratt@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] tilt: 0.33.5 -> 0.33.6
Date: Wed, 18 Oct 2023 16:38:47 +0000
Message-ID: <258621.c1768935788@nixpkgs.nixlore.dev>
In-Reply-To: <258621@nixpkgs.nixlore.dev>
References: <258621@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/258621#issuecomment-1768935788
X-GitHub-Login: glennpratt
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This build is broken for myself and others. Not yet sure if that's a nix issue or upstream issue.


# Broken
```
$ tilt up
Tilt started on http://localhost:10350/
v0.33.6, built 
Tilt analytics disabled: Environment variable DO_NOT_TRACK=1
Error: running in prod mode, but JS/CSS files are not available.
Please report this: https://github.com/tilt-dev/tilt/issues
```

# Not broken
```
$ tilt up
Tilt started on http://localhost:10350/
v0.33.5, built 

Tilt analytics disabled: Environment variable DO_NOT_TRACK=1

(space) to open the browser
(s) to stream logs (--stream=true)
(t) to open legacy terminal mode (--legacy=true)
(ctrl-c) to exit
```
