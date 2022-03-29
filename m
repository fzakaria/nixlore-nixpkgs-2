From: "jpotier" <jpotier@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] vcv-rack: 1.1.6 -> 2.0.6
Date: Tue, 29 Mar 2022 04:52:50 +0000
Message-ID: <148479.c1081400758@nixpkgs.nixlore.dev>
In-Reply-To: <148479@nixpkgs.nixlore.dev>
References: <148479@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/148479#issuecomment-1081400758
X-GitHub-Login: jpotier
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

This has now been open for almost a quarter of a year, and I'm not feeling like progress is made.

I still have this random build problem other have expressed here too:

```
/nix/store/cdm6zywd51mbabxhklsixwcskv4n70s3-binutils-2.35.2/bin/ld: cannot find -lRack
```

Once in a blue moon.

I feel the PR is mostly good, but not there yet, and unfortunately, my itch was scratched (I now have a working version of Rack2 to use for myself, this one) so my motivation is mostly gone. I'll close my PR here, and I encourage anyone to pick it up and finish it for the community to enjoy, do not hesitate to reuse this PR and call it your own if it helps. I don't want to be the blocking factor in this process, and I feel that having an open PR for Rack2 in the pipes may prevent others to give it a go.
