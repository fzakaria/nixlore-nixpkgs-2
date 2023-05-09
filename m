From: "xenoscopic" <xenoscopic@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] mutagen: Correct license
Date: Tue, 09 May 2023 19:59:02 +0000
Message-ID: <230802.c1540812776@nixpkgs.nixlore.dev>
In-Reply-To: <230802@nixpkgs.nixlore.dev>
References: <230802@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/230802#issuecomment-1540812776
X-GitHub-Login: xenoscopic
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

@vamega You can build the MIT only binaries using the build script:

```
go run scripts/build.go --mode=release
```

That will place the release bundles in `build/release`.

This needs to be done on a macOS builder (for all platforms) to support the cgo bindings needed for FSEvents.
