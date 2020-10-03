From: "InLaw" <InLaw@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: nixpkgs spyder - ERROR: Could not find a version that satisfies the requirement parso==0.7.0 (from spyder==4.1.4) (from versions: none)
Date: Sat, 03 Oct 2020 13:13:57 +0000
Message-ID: <99455.c703101837@nixpkgs.nixlore.dev>
In-Reply-To: <99455@nixpkgs.nixlore.dev>
References: <99455@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/99455#issuecomment-703101837
X-GitHub-Login: InLaw
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

FYI: the channels are standard (only the naming is adjusted to unstables) [nixpkgs is not clear naming compared to nixos-unstable]

----

how would you integrate  [kite](https://www.kite.com/integrations/spyder/) into spyder (like the second popup is suggesting)?


----


when opening spyder3, it shows 

```
kf5.kservice.services: The desktop entry file "/run/current-system/sw/share/applications/qemu.desktop" has Type= "Application" but no Exec line
kf5.kservice.sycoca: Invalid Service :  "/run/current-system/sw/share/applications/qemu.desktop"
```

in the app it pops up 

```
You have missing dependencies!


# Mandatory:
jedi =0.17.1 : 0.17.2 (NOK)
parso =0.7.0 : 0.8.0 (NOK)


Please install them to avoid this message.

Note: Spyder could work without some of these dependencies, however to have a smooth experience when using Spyder we strongly recommend you to install all the listed missing dependencies.

Failing to install these dependencies might result in bugs. Please be sure that any found bugs are not the direct result of missing dependencies, prior to reporting a new issue.
```

![202010-03_1500_46__](https://user-images.githubusercontent.com/16096709/94992354-c47b3780-0589-11eb-855e-752be0e300c6.png)
