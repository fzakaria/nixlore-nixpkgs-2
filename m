From: "bnjmnt4n" <bnjmnt4n@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/4] neovide: init at ba42855
Date: Thu, 27 May 2021 02:42:52 +0000
Message-ID: <122998.c849274171@nixpkgs.nixlore.dev>
In-Reply-To: <122998@nixpkgs.nixlore.dev>
References: <122998@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/122998#issuecomment-849274171
X-GitHub-Login: bnjmnt4n
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Ah, for some reason, running `nix-shell -p neovide` was giving that error, but including this in my NixOS configuration built successfully, and I'm now seeing an identical error to the one mentioned above:

```
Ignored client type property: "methods"
Ignored client type property: "attributes"
MESA-INTEL: warning: Performance support disabled, consider sysctl dev.i915.perf_stream_paranoid=0

thread 'main' panicked at 'Could not create surface', src/renderer/rendered_window.rs:40:6
note: run with `RUST_BACKTRACE=1` environment variable to display a backtrace
```

Thanks for the help, and I'll follow along to the other issue created.
