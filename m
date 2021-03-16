From: "rmcgibbo" <rmcgibbo@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] klayout: 0.26.10 -> 0.26.11
Date: Tue, 16 Mar 2021 01:38:40 +0000
Message-ID: <115867.c799877526@nixpkgs.nixlore.dev>
In-Reply-To: <115867@nixpkgs.nixlore.dev>
References: <115867@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/115867#issuecomment-799877526
X-GitHub-Login: rmcgibbo
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
[nix-shell:~/projects/nixpkgs]$ /nix/store/j4kmv6g79psv6275lsvp6x8zq5qhh9pv-klayout-0.26.11/bin/klayout 
Info: Warning: Ignoring XDG_SESSION_TYPE=wayland on Gnome. Use QT_QPA_PLATFORM=wayland to run on Wayland anyway.
Aborted (core dumped)
```

Crashes on opening. Probably needs a wayland Qt wrapper?
