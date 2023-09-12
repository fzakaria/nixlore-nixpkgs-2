From: "risicle" <risicle@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/2] dockerTools: use makeOverridable for buildImage family of functions
Date: Tue, 12 Sep 2023 22:15:53 +0000
Message-ID: <208944.c1716590452@nixpkgs.nixlore.dev>
In-Reply-To: <208944@nixpkgs.nixlore.dev>
References: <208944@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/208944#issuecomment-1716590452
X-GitHub-Login: risicle
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

```
docker # [  382.861639] dockerd[895]: time="2023-09-12T21:47:41.600272616Z" level=info msg="Layer sha256:e4452b4eeb643615eed8321271a15ea843c23c3fa3c426241095961022cd4869 cleaned up"
docker # Error processing tar file(exit status 1): write /nix/store/vnwdak3n1w2jjil119j65k8mw1z23p84-glibc-2.35-224/lib/gconv/IBM1390.so: no space left on device
```

Appears to work though if I give the test machine more disk space.
