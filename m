From: "gernotfeichter" <gernotfeichter@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Clevis needs options for initrd
Date: Sat, 06 Jan 2024 18:24:51 +0000
Message-ID: <121636.c1879775289@nixpkgs.nixlore.dev>
In-Reply-To: <121636@nixpkgs.nixlore.dev>
References: <121636@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/121636#issuecomment-1879775289
X-GitHub-Login: gernotfeichter
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I am successfully using that since recently. As mentioned, it is in nixos-unstable currently.

Since it is not trivial how to configure this to get it running, I just hint at this comment right now: https://github.com/NixOS/nixpkgs/pull/257525#issuecomment-1869119413

I suggest we leave this issue open till an entry in the nixos manual is created.

I might find motivation to do that but I can not guarantee it.

Update/Notes:
- I could document a straightforward working/tested way for the case where the nixos machine gets its IP via DHCP over ethernet. However, since I also want this to run via WIFI on some of my machines, for which I could not get it to run yet, I am hesitant to create a docu PR yet.
- But basically what prevents me is confusion of how networking is best done in initrd, there seem to be a couple of options, interesting, perhaps wait for: https://github.com/NixOS/nixpkgs/pull/264967 (hopefully this covers initrd networking as well)
