From: "jonringer" <jonringer@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] pipewire: wrap pipewire-pulse with pulseaudio
Date: Tue, 22 Mar 2022 03:54:35 +0000
Message-ID: <165125.c1074697603@nixpkgs.nixlore.dev>
In-Reply-To: <165125@nixpkgs.nixlore.dev>
References: <165125@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/165125#issuecomment-1074697603
X-GitHub-Login: jonringer
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Fix the build, also this is "only" a 9MB increase in closure size:

```
$ nix path-info -Sh ./result-pulse
/nix/store/z77lli69khq2zhyggndr36kn06idp7h0-pipewire-0.3.48-pulse	 514.3M
$ nix path-info -Sh ./result-pulse
/nix/store/9w6iv09bgdrhan4qpp9mlq2q87nr4cw4-pipewire-0.3.48-pulse	 523.3M
```
