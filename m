From: "tex" <tex@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: cups crashing
Date: Tue, 23 Mar 2021 21:00:06 +0000
Message-ID: <107011.c805256270@nixpkgs.nixlore.dev>
In-Reply-To: <107011@nixpkgs.nixlore.dev>
References: <107011@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/107011#issuecomment-805256270
X-GitHub-Login: tex
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
Mar 23 21:55:41 nixos cupsd[884]: (monitor) job-state = processing
Mar 23 21:55:41 nixos cupsd[884]: (monitor) job-state = processing
Mar 23 21:55:42 nixos cupsd[884]: Expiring subscriptions...
Mar 23 21:55:48 nixos cupsd[884]: double free or corruption (out)
Mar 23 21:55:48 nixos cupsd[884]: Expiring subscriptions...
Mar 23 21:55:48 nixos cupsd[884]: PID 8968 (/nix/store/2i3rw5darnwyhk1qpichb9rbm1hikmvw-cups-progs/lib/cups/filter/imagetoraster) crash>
Mar 23 21:55:48 nixos systemd-coredump[8981]: Process 8968 (.imagetoraster-) of user 36 dumped core.
```
