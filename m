From: "autra" <autra@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: vlc: DLNA/uPnP client doesn't work or detect anything
Date: Tue, 23 Apr 2024 08:59:17 +0000
Message-ID: <211419.c2071780046@nixpkgs.nixlore.dev>
In-Reply-To: <211419@nixpkgs.nixlore.dev>
References: <211419@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/211419#issuecomment-2071780046
X-GitHub-Login: autra
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Still an issue here as well. Full debug log (`VLC_VERBOSE=3 vlc`, open the playlist interface and click "Universal plug'n'Play"). These are the logs that appears once I click on "Universal Plug'n'Play):

```

[00007f65d47716c0] main services discovery debug: looking for services_discovery module matching "upnp": 15 candidates
[00007f65d47716c0] upnp services discovery: Initializing libupnp on 'default' interface
[00007f65d47716c0] main services discovery debug: using services_discovery module "upnp"
[0000000000a4f1c0] dbus interface debug: Getting All properties
[0000000000a4f1c0] dbus interface debug: Getting All properties
[0000000000a4f1c0] dbus interface debug: Getting property Position
[00007f65d47716c0] upnp services discovery warning: search timeout
[00007f65d47716c0] upnp services discovery warning: search timeout
```

I have tested both with firewall on or off.
