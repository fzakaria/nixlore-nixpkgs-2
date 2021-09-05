From: "j-steinbach" <j-steinbach@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: xmind: crash
Date: Sun, 05 Sep 2021 15:17:37 +0000
Message-ID: <122916.c913173695@nixpkgs.nixlore.dev>
In-Reply-To: <122916@nixpkgs.nixlore.dev>
References: <122916@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/122916#issuecomment-913173695
X-GitHub-Login: j-steinbach
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I also experience the mentioned issue. As XMind is (imo) the best mind-mapping software available*, it would be nice if this could get fixed. 
Unfortunately I am a noob, so I don't really know where to start -- if someone points me into the right direction, I would be willing to do the work.

```terminal
$ XMind

(java:43246): Gtk-ERROR **: 17:04:12.401: GTK+ 2.x symbols detected. Using GTK+ 2.x and GTK+ 3 in the same process is not supported
```

Metadata

``` terminal
$ nix-shell -p nix-info --run "nix-info -m"

this path will be fetched (0.00 MiB download, 0.00 MiB unpacked):
  /nix/store/jnry85gfn98s504g7wafp21l52vcazab-nix-info
copying path '/nix/store/jnry85gfn98s504g7wafp21l52vcazab-nix-info' from 'https://cache.nixos.org'...
 - system: `"x86_64-linux"`
 - host os: `Linux 5.10.57, NixOS, 21.11 (Porcupine)`
 - multi-user?: `yes`
 - sandbox: `yes`
 - version: `nix-env (Nix) 2.4pre20210802_47e96bb`
 - channels(jst): `""`
 - nixpkgs: `/nix/var/nix/profiles/per-user/root/channels/nixos`
 ```


---

Regarding the `it seem not to be free software anymore`: There are three versions: XMind (2021), XMind 8 free and XMind 8 pro. XMind 8 free is the version in the pkgs.  See the comparison:

- https://support.xmind.net/hc/en-us/articles/360042544171-What-are-the-differences-between-XMind-8-free-version-and-XMind-8-Pro-
- https://support.xmind.net/hc/en-us/articles/360028231712-What-are-the-differences-between-XMind-2021-and-XMind-8-Pro-

Note: I just noticed that the pkg is pulling version 8, when there is an update 9 available `https://www.xmind.net/xmind/downloads/xmind-8-update9-linux.zip`.

-----

* Compared against *vym*, *minder*, *heimer*, *freemind*, *freeplane*, *semantik* and *treesheets*.
* E: Actually, freeplane is a good alternative! Very featureful, just make sure to hide all the UI elements and choose the groovbox-light template.
