From: "therishidesai" <therishidesai@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mcap-cli: init at v0.0.31
Date: Sat, 20 May 2023 00:53:50 +0000
Message-ID: <220057.c1555402922@nixpkgs.nixlore.dev>
In-Reply-To: <220057@nixpkgs.nixlore.dev>
References: <220057@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/220057#issuecomment-1555402922
X-GitHub-Login: therishidesai
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@zowoq So I need `GOWORK` enabled to get all of their tests to pass but as I showed earlier when `GOWORK` is enabled and I use `sourceRoot` it fails with this error:

```
go: -mod may only be set to readonly when in workspace mode, but it i>
        Remove the -mod flag to use the default readonly value,
        or set GOWORK=off to disable workspace mode.
 ```
 
 So then I tried to set `proxyVendor=true` but then that fails with the following:
 ```
        > go: updating go.sum: open /build/mcap/go/go.work.sum: permission denied
```
