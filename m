From: "GovanifY" <GovanifY@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] ruffle: nightly-2022-02-02 -> nightly-2022-09-26
Date: Mon, 26 Sep 2022 09:33:26 +0000
Message-ID: <192999.r1119895985@nixpkgs.nixlore.dev>
In-Reply-To: <192999@nixpkgs.nixlore.dev>
References: <192999@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/192999#pullrequestreview-1119895985
X-GitHub-Login: GovanifY
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hey, thanks a lot for the package update, that was something I wanted to do since a bit but didn't had the time to do so yet. `ruffle_desktop` seems to work beautifully but `exporter` seems to get hung up on hardware acceleration:

```
Error: Ruffle requires hardware acceleration, but no compatible graphics device was found supporting Vulkan, DirectX 12, DirectX 11, Metal or Web GPU
```

While, from the looks of it, the wrapProgram change probably isn't related do you have any idea what this could be caused by?

Other than that everything LGTM!
