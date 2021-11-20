From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Collision between nbclient and jupyter_client
Date: Sat, 20 Nov 2021 20:11:31 +0000
Message-ID: <145968.c974705327@nixpkgs.nixlore.dev>
In-Reply-To: <145968@nixpkgs.nixlore.dev>
References: <145968@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/145968#issuecomment-974705327
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This appears to have broken `nbclient`: https://hydra.nixos.org/build/158386869

```
checking for references to /build/ in /nix/store/ccm2877zwmphld27k4qqhsjy20jjnb6i-python3.8-nbclient-0.5.8...
rm: cannot remove '/nix/store/ccm2877zwmphld27k4qqhsjy20jjnb6i-python3.8-nbclient-0.5.8/bin/.jupyter-run-wrapped': No such file or directory
```

Edit: sorry, I'll post on the PR not the issue...
