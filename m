From: "SomeoneSerge" <SomeoneSerge@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] alice-vision: init at 3.0.0, add 3.1.0
Date: Tue, 11 Jun 2024 11:39:21 +0000
Message-ID: <256115.c2160544210@nixpkgs.nixlore.dev>
In-Reply-To: <256115@nixpkgs.nixlore.dev>
References: <256115@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/256115#issuecomment-2160544210
X-GitHub-Login: SomeoneSerge
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

In addition to the nanoflann failure, I'm seeing this:

```
alice-vision> /nix/store/bgcaxhhxswzvmxjbbgvvaximm5hwghz1-binutils-2.41/bin/ld: warning: libboost_thread.so.1.81.0, needed by /nix/store/2viiyhdypfw0v0ygxk0vvgyzyq0fad76-openimageio-2.5.5.0/lib/libOpenImageIO.so.2
.5.5, may conflict with libboost_thread.so.1.79.0
```
