From: "michzappa" <michzappa@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] f1viewer: 2.4.0 -> 2.5.0
Date: Sat, 12 Feb 2022 11:57:13 +0000
Message-ID: <159262.r880849784@nixpkgs.nixlore.dev>
In-Reply-To: <159262@nixpkgs.nixlore.dev>
References: <159262@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/159262#pullrequestreview-880849784
X-GitHub-Login: michzappa
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

I had tried to initially put 2.5.0 into nixpkgs but it doesn't build with the default version of golang at the moment:
```
error: builder for '/nix/store/3wimd2mw05f0wfgdhj5qp0zmniq0rcva-f1viewer-2.5.0.drv' failed with exit code 1;
       last 8 log lines:
       > unpacking sources
       > unpacking source archive /nix/store/7l5w2m3sbgfs41npi7v9igw2rrqa52cl-source
       > source root is source
       > patching sources
       > configuring
       > building
       > Building subPackage .
       > internal/ui/state.go:10:2: //go:build comment without // +build comment
```

I'm not actually a golang guy so I got stuck here, and since there aren't necessary features in 2.5.0 I stuck with 2.4.0.

Also, the vendor SHA256 which was auto-generated did not work and will need to be changed. Not sure if this should be closed and then attempted again in the future (or maybe I'll try it manually).
