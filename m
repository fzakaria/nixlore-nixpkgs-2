From: "keldu" <keldu@users.noreply.github.com>
To: nixpkgs@nixlore.dev
Subject: Re: Configuring for a hip dependency produces CMake Error in hip-config.cmake during build
Date: Fri, 17 Mar 2023 11:05:53 +0000
Message-ID: <216655.c1473667912@nixpkgs.nixlore.dev>
In-Reply-To: <216655@nixpkgs.nixlore.dev>
References: <216655@nixpkgs.nixlore.dev>
List-Id: <nixpkgs.nixlore.dev>
X-GitHub-URL: https://github.com/NixOS/nixpkgs/issues/216655#issuecomment-1473667912
X-GitHub-Login: keldu
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Setting the `HIP_PATH` env to `${hip}` solves the issue with 

```
CMake Error at hip/CMakeLists.txt:90 (hip_add_library):
  Unknown CMake command "hip_add_library".
```

Not sure if I'm that happy about that.
