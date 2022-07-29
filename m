From: "yanganto" <yanganto@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: [PATCH 0/1] czkawka: 4.1.0 -> 5.0.1
Date: Fri, 29 Jul 2022 09:20:43 +0000
Message-ID: <183607.c1199060321@nixpkgs.nixlore.dev>
In-Reply-To: <183607@nixpkgs.nixlore.dev>
References: <183607@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/pull/183607#issuecomment-1199060321
X-GitHub-Login: yanganto
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi @totoroot 
There may be a problem with gtk4.  
```
panicked at 'Tests failed to initialize gtk: BoolError { message: "Failed to initialize GTK", filename: "/build/czkawka-5.0.0-vendor.tar.gz/gtk4/src/rt.rs", function: "gtk4::rt", line: 145 }', /build/czkawka-5.0.0-vendor.tar.gz/gtk4/src/lib.rs:88:27
```

Could you try with `nixpkgs-review pr 183607` from your side?
Thanks. :)
